import 'package:findmypool_client/findmypool_client.dart';
import 'package:flutter/foundation.dart';

import '../client.dart';

/// Central application controller for Commute IQ.
///
/// Connects Flutter screens directly to Serverpod (`client.commute.*`) and
/// holds live state for demo profiles, campus discovery, ride matching,
/// Make My Match alternatives, requests, weekly planner, saved requests,
/// area demand, and Commute Streaks & Rewards.
class CommuteController extends ChangeNotifier {
  CommuteController();

  bool isInitializing = true;
  bool isBusy = false;
  String? globalError;
  String? lastBannerMessage;

  List<Campus> campuses = [];
  List<DemoProfile> profiles = [];
  Map<int, List<CampusStop>> stopsByCampus = {};
  Map<int, List<NearbyStopPair>> nearbyPairsByCampus = {};

  DemoProfile? activeProfile;
  Campus? selectedCampus;

  // Discovery / campus rides
  List<RideWithStops> campusRides = [];

  // Search & Make My Match state
  RideSearchQuery? lastQuery;
  RideSearchResponse? searchResponse;
  MakeMyMatchResponse? makeMyMatchResponse;
  bool hasRequestedMakeMyMatch = false;

  // Driver & Rider live lists
  List<RideWithStops> driverRides = [];
  List<RideRequest> driverIncomingRequests = [];
  List<RideRequest> riderRequests = [];

  // Weekly planner state (defaults aligned to Ananya demo scenario)
  String plannerPickupStop = 'Kompally';
  String plannerDropStop = 'Demo College';
  int plannerStartMinutes = 8 * 60; // 8:00 AM
  int plannerEndMinutes = 8 * 60 + 20; // 8:20 AM
  RideType plannerRideType = RideType.car;
  List<String> plannerSelectedDays = ['monday', 'tuesday', 'wednesday', 'friday'];
  List<PlannerDayEntry> weeklyPlanner = [];

  // Saved requests & area demand
  List<SavedUnmatchedRequest> savedRequests = [];
  List<AreaDemandSummary> areaDemand = [];

  // Streaks & Rewards state
  StreakRewardSummary? streakRewards;

  // Navigation index controlled by AppShell
  int currentTabIndex = 0;

  void setTab(int index) {
    currentTabIndex = index;
    notifyListeners();
  }

  List<CampusStop> get currentCampusStops {
    final id = selectedCampus?.id;
    if (id == null) return const [];
    return stopsByCampus[id] ?? const [];
  }

  List<NearbyStopPair> get currentNearbyPairs {
    final id = selectedCampus?.id;
    if (id == null) return const [];
    return nearbyPairsByCampus[id] ?? const [];
  }

  /// All ride requests involving the active profile (as driver or rider),
  /// useful for completion actions in Streaks & Rewards.
  List<RideRequest> get activeProfileConfirmedOrCompletedRequests {
    final byId = <int, RideRequest>{};
    for (final r in riderRequests) {
      if (r.id != null &&
          (r.status == RideRequestStatus.confirmed ||
              r.status == RideRequestStatus.completed)) {
        byId[r.id!] = r;
      }
    }
    for (final r in driverIncomingRequests) {
      if (r.id != null &&
          (r.status == RideRequestStatus.confirmed ||
              r.status == RideRequestStatus.completed)) {
        byId[r.id!] = r;
      }
    }
    final list = byId.values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  int get pendingIncomingCount => driverIncomingRequests
      .where((r) => r.status == RideRequestStatus.pending)
      .length;

  /// Bootstraps the app: idempotently seeds demo data, loads campuses,
  /// stops, demo profiles, selects Ananya (rider) by default, and refreshes data.
  Future<void> initialize() async {
    isInitializing = true;
    globalError = null;
    notifyListeners();

    try {
      await client.commute.ensureDemoSeeded();
      await _loadCatalog();

      if (profiles.isNotEmpty) {
        activeProfile = profiles.firstWhere(
          (p) => p.demoKey == 'rider-ananya',
          orElse: () => profiles.first,
        );
      }

      if (activeProfile != null && campuses.isNotEmpty) {
        selectedCampus = campuses.firstWhere(
          (c) => c.id == activeProfile!.campusId,
          orElse: () => campuses.first,
        );
      } else if (campuses.isNotEmpty) {
        selectedCampus = campuses.first;
      }

      _applyDefaultStopsForCampus();
      await refreshAll();
    } catch (e) {
      globalError = _friendlyError(e);
    } finally {
      isInitializing = false;
      notifyListeners();
    }
  }

  Future<void> _loadCatalog() async {
    campuses = await client.commute.getCampuses();
    profiles = await client.commute.getDemoProfiles();

    for (final campus in campuses) {
      if (campus.id == null) continue;
      final stops = await client.commute.getCampusStops(campus.id!);
      final pairs = await client.commute.getNearbyStopPairs(campus.id!);
      stopsByCampus[campus.id!] = stops;
      nearbyPairsByCampus[campus.id!] = pairs;
    }
  }

  void _applyDefaultStopsForCampus() {
    final stops = currentCampusStops;
    if (stops.length < 2) return;
    final hasKompally = stops.any((s) => s.stopName == 'Kompally');
    final hasCollege = stops.any((s) => s.stopName == 'Demo College');
    if (hasKompally && hasCollege) {
      plannerPickupStop = 'Kompally';
      plannerDropStop = 'Demo College';
    } else {
      plannerPickupStop = stops.first.stopName;
      plannerDropStop = stops.last.stopName;
    }
  }

  /// Switches the active demo profile for jury demonstration.
  Future<void> selectProfile(DemoProfile profile) async {
    activeProfile = profile;
    final campusMatch = campuses.where((c) => c.id == profile.campusId);
    if (campusMatch.isNotEmpty) {
      selectedCampus = campusMatch.first;
      _applyDefaultStopsForCampus();
    }
    searchResponse = null;
    makeMyMatchResponse = null;
    hasRequestedMakeMyMatch = false;
    notifyListeners();
    await refreshAll();
  }

  /// Switches the active campus filter for campus-focused discovery.
  Future<void> selectCampus(Campus campus) async {
    selectedCampus = campus;
    _applyDefaultStopsForCampus();
    searchResponse = null;
    makeMyMatchResponse = null;
    hasRequestedMakeMyMatch = false;
    notifyListeners();
    await refreshCampusData();
    await refreshWeeklyPlanner();
  }

  Future<void> refreshAll() async {
    final profile = activeProfile;
    final campus = selectedCampus;
    if (profile == null || profile.id == null) return;

    try {
      globalError = null;
      await Future.wait([
        if (campus != null && campus.id != null) refreshCampusData(),
        refreshProfileData(profile.id!),
      ]);
      await refreshWeeklyPlanner();
    } catch (e) {
      globalError = _friendlyError(e);
    }
    notifyListeners();
  }

  Future<void> refreshCampusData() async {
    final campusId = selectedCampus?.id;
    if (campusId == null) return;
    final results = await Future.wait([
      client.commute.getRidesForCampus(campusId),
      client.commute.getAreaDemandSummary(campusId),
    ]);
    campusRides = results[0] as List<RideWithStops>;
    areaDemand = results[1] as List<AreaDemandSummary>;
    notifyListeners();
  }

  Future<void> refreshProfileData(int profileId) async {
    final results = await Future.wait([
      client.commute.getRidesForDriver(profileId),
      client.commute.getDriverIncomingRequests(profileId),
      client.commute.getRiderRequests(profileId),
      client.commute.getSavedRequestsForRider(profileId),
      client.commute.getStreakAndRewards(profileId),
    ]);
    driverRides = results[0] as List<RideWithStops>;
    driverIncomingRequests = results[1] as List<RideRequest>;
    riderRequests = results[2] as List<RideRequest>;
    savedRequests = results[3] as List<SavedUnmatchedRequest>;
    streakRewards = results[4] as StreakRewardSummary;
    notifyListeners();
  }

  Future<void> refreshWeeklyPlanner() async {
    final profile = activeProfile;
    final campus = selectedCampus;
    if (profile?.id == null || campus?.id == null) return;

    weeklyPlanner = await client.commute.getWeeklyPlanner(
      riderProfileId: profile!.id!,
      campusId: campus!.id!,
      pickupStop: plannerPickupStop,
      dropStop: plannerDropStop,
      preferredStartMinutes: plannerStartMinutes,
      preferredEndMinutes: plannerEndMinutes,
      rideType: plannerRideType,
      selectedDays: plannerSelectedDays,
    );
    notifyListeners();
  }

  Future<void> updatePlannerPreferences({
    String? pickupStop,
    String? dropStop,
    int? startMinutes,
    int? endMinutes,
    RideType? rideType,
    List<String>? selectedDays,
  }) async {
    if (pickupStop != null) plannerPickupStop = pickupStop;
    if (dropStop != null) plannerDropStop = dropStop;
    if (startMinutes != null) plannerStartMinutes = startMinutes;
    if (endMinutes != null) plannerEndMinutes = endMinutes;
    if (rideType != null) plannerRideType = rideType;
    if (selectedDays != null) plannerSelectedDays = selectedDays;
    notifyListeners();
    await refreshWeeklyPlanner();
  }

  /// Driver action: offers a new ride through Serverpod.
  Future<RideWithStops> offerRide(OfferRideInput input) async {
    isBusy = true;
    notifyListeners();
    try {
      final created = await client.commute.offerRide(input);
      await refreshAll();
      return created;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Rider action: runs deterministic exact-match search on the backend.
  Future<RideSearchResponse> findRides(RideSearchQuery query) async {
    isBusy = true;
    hasRequestedMakeMyMatch = false;
    makeMyMatchResponse = null;
    lastQuery = query;
    notifyListeners();
    try {
      final response = await client.commute.findRides(query);
      searchResponse = response;
      // Sync planner with latest search preferences for consistency.
      plannerPickupStop = query.pickupStop;
      plannerDropStop = query.dropStop;
      plannerStartMinutes = query.preferredStartMinutes;
      plannerEndMinutes = query.preferredEndMinutes;
      plannerRideType = query.rideType;
      plannerSelectedDays = query.travelDays;
      await refreshWeeklyPlanner();
      return response;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Rider action: explicitly invokes signature "Make My Match" alternatives.
  Future<MakeMyMatchResponse> runMakeMyMatch() async {
    final query = lastQuery;
    if (query == null) {
      throw CommuteException(
        message: 'Run a ride search first to explore alternatives.',
        code: 'NO_QUERY',
      );
    }
    isBusy = true;
    hasRequestedMakeMyMatch = true;
    notifyListeners();
    try {
      final response = await client.commute.makeMyMatch(query);
      makeMyMatchResponse = response;
      return response;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Rider action: requests a seat on a specific ride and travel day.
  Future<RideRequest> requestRide({
    required MatchResult match,
    required String travelDay,
  }) async {
    final profile = activeProfile;
    if (profile?.id == null || match.ride.ride.id == null) {
      throw CommuteException(
        message: 'Select a demo profile before requesting a ride.',
        code: 'MISSING_PROFILE',
      );
    }
    isBusy = true;
    notifyListeners();
    try {
      final altNote = match.adjustmentNotes.isNotEmpty
          ? match.adjustmentNotes.join(' ')
          : null;
      final created = await client.commute.createRideRequest(
        rideId: match.ride.ride.id!,
        riderProfileId: profile!.id!,
        pickupStop: match.pickupStop,
        dropStop: match.dropStop,
        travelDay: travelDay,
        isAlternative: match.kind == MatchKind.alternative,
        alternativeNote: altNote,
      );
      await refreshAll();
      return created;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Driver action: accepts or declines a pending ride request.
  Future<RideRequest> respondToRequest({
    required int requestId,
    required bool accept,
  }) async {
    final profile = activeProfile;
    if (profile?.id == null) {
      throw CommuteException(
        message: 'Select a driver demo profile first.',
        code: 'MISSING_PROFILE',
      );
    }
    isBusy = true;
    notifyListeners();
    try {
      final updated = await client.commute.respondToRideRequest(
        requestId: requestId,
        driverProfileId: profile!.id!,
        accept: accept,
      );
      await refreshAll();
      return updated;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Demo completion action for both driver and rider.
  /// Both participants must confirm before the ride becomes `completed`,
  /// contributes to Commute Streak, and awards 10 Commute Points each.
  Future<RideRequest> markRideCompleted(int requestId) async {
    final profile = activeProfile;
    if (profile?.id == null) {
      throw CommuteException(
        message: 'Select a demo profile first.',
        code: 'MISSING_PROFILE',
      );
    }
    isBusy = true;
    notifyListeners();
    try {
      final updated = await client.commute.markRideCompleted(
        requestId: requestId,
        profileId: profile!.id!,
      );
      await refreshAll();
      return updated;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  /// Rider action: saves an unmatched request so drivers can see aggregate demand.
  Future<SavedUnmatchedRequest> saveCurrentUnmatchedRequest() async {
    final profile = activeProfile;
    final query = lastQuery;
    if (profile?.id == null || query == null) {
      throw CommuteException(
        message: 'No search criteria to save yet.',
        code: 'NO_QUERY',
      );
    }
    isBusy = true;
    notifyListeners();
    try {
      final saved = await client.commute.saveUnmatchedRequest(
        riderProfileId: profile!.id!,
        campusId: query.campusId,
        pickupArea: query.pickupStop,
        dropStop: query.dropStop,
        preferredStartMinutes: query.preferredStartMinutes,
        preferredEndMinutes: query.preferredEndMinutes,
        rideType: query.rideType,
        travelDays: query.travelDays,
      );
      await refreshAll();
      return saved;
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  String _friendlyError(Object e) {
    if (e is CommuteException) return e.message;
    return e.toString().replaceFirst('Exception: ', '');
  }
}
