import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../commute_time.dart';
import '../matching/ride_matching_engine.dart';
import '../seed/demo_seed.dart';

/// Main Serverpod RPC endpoint for Commute IQ.
///
/// Owner: Meghana (Serverpod backend models, endpoints, database, request flow).
/// Uses [RideMatchingEngine] (owned by Rithika) for deterministic matching,
/// Make My Match alternatives, and streak/reward calculations.
class CommuteEndpoint extends Endpoint {
  /// Idempotently seeds demo campuses, stops, profiles, rides, requests, and
  /// reward examples. Safe to call on every app start.
  Future<void> ensureDemoSeeded(Session session) async {
    await CommuteDemoSeed.ensureSeeded(session);
  }

  /// Returns all sample campuses.
  Future<List<Campus>> getCampuses(Session session) async {
    return Campus.db.find(
      session,
      orderBy: (t) => t.name,
    );
  }

  /// Returns predefined sample stops for a campus, ordered along the corridor.
  Future<List<CampusStop>> getCampusStops(
    Session session,
    int campusId,
  ) async {
    return CampusStop.db.find(
      session,
      where: (t) => t.campusId.equals(campusId),
      orderBy: (t) => t.sortOrder,
    );
  }

  /// Returns predefined nearby sample stop pairs for a campus.
  Future<List<NearbyStopPair>> getNearbyStopPairs(
    Session session,
    int campusId,
  ) async {
    return NearbyStopPair.db.find(
      session,
      where: (t) => t.campusId.equals(campusId),
    );
  }

  /// Returns all available demo profiles (clearly marked as demo).
  Future<List<DemoProfile>> getDemoProfiles(Session session) async {
    return DemoProfile.db.find(
      session,
      orderBy: (t) => t.id,
    );
  }

  /// Validates and saves a new ride offered by a driver.
  Future<RideWithStops> offerRide(
    Session session,
    OfferRideInput input,
  ) async {
    final driver = await DemoProfile.db.findById(
      session,
      input.driverProfileId,
    );
    if (driver == null) {
      throw CommuteException(
        message: 'Selected demo driver profile was not found.',
        code: 'PROFILE_NOT_FOUND',
      );
    }

    final campus = await Campus.db.findById(session, input.campusId);
    if (campus == null) {
      throw CommuteException(
        message: 'Selected campus was not found.',
        code: 'CAMPUS_NOT_FOUND',
      );
    }

    if (input.totalSeats < 1 || input.totalSeats > 6) {
      throw CommuteException(
        message: input.rideType == RideType.bike
            ? 'Bike rides must offer between 1 and 2 seats.'
            : 'Please enter between 1 and 6 available seats.',
        code: 'INVALID_SEAT_COUNT',
      );
    }

    if (input.rideType == RideType.bike && input.totalSeats > 2) {
      throw CommuteException(
        message: 'A bike ride can offer at most 2 seats (typically 1).',
        code: 'INVALID_BIKE_SEATS',
      );
    }

    final days = CommuteTime.normalizeDays(input.recurringDays);
    if (days.isEmpty) {
      throw CommuteException(
        message: 'Please select at least one recurring travel day.',
        code: 'MISSING_DAYS',
      );
    }

    final cleanedStops = input.stops
        .map(
          (s) => RideStopInput(
            stopName: s.stopName.trim(),
            pickupMinutes: s.pickupMinutes,
          ),
        )
        .toList();

    if (cleanedStops.length < 2) {
      throw CommuteException(
        message: 'Please add at least a pickup stop and a drop stop.',
        code: 'INSUFFICIENT_STOPS',
      );
    }

    final seenNames = <String>{};
    for (var i = 0; i < cleanedStops.length; i++) {
      final stop = cleanedStops[i];
      if (stop.stopName.isEmpty) {
        throw CommuteException(
          message: 'Stop #${i + 1} cannot be blank.',
          code: 'EMPTY_STOP',
        );
      }
      final lower = stop.stopName.toLowerCase();
      if (!seenNames.add(lower)) {
        throw CommuteException(
          message:
              'Duplicate stop "${stop.stopName}". Pickup, intermediate, and drop stops must be distinct.',
          code: 'DUPLICATE_STOP',
        );
      }
      if (stop.pickupMinutes < 0 || stop.pickupMinutes > 1439) {
        throw CommuteException(
          message: 'Illustrative pickup time for "${stop.stopName}" is invalid.',
          code: 'INVALID_TIME',
        );
      }
      if (i > 0 && stop.pickupMinutes <= cleanedStops[i - 1].pickupMinutes) {
        throw CommuteException(
          message:
              'Pickup time at "${stop.stopName}" must be later than "${cleanedStops[i - 1].stopName}".',
          code: 'NON_INCREASING_TIME',
        );
      }
    }

    final rideKey = 'ride-${const Uuid().v4()}';

    return session.db.transaction((tx) async {
      final ride = await Ride.db.insertRow(
        session,
        Ride(
          rideKey: rideKey,
          driverProfileId: driver.id!,
          campusId: campus.id!,
          driverName: driver.displayName,
          campusName: campus.name,
          rideType: input.rideType,
          totalSeats: input.totalSeats,
          recurringDays: days,
          notes: input.notes?.trim().isEmpty ?? true ? null : input.notes!.trim(),
          isDemo: true,
          isActive: true,
        ),
        transaction: tx,
      );

      final stopRows = <RideStop>[];
      for (var i = 0; i < cleanedStops.length; i++) {
        final row = await RideStop.db.insertRow(
          session,
          RideStop(
            rideId: ride.id!,
            stopName: cleanedStops[i].stopName,
            stopOrder: i,
            pickupMinutes: cleanedStops[i].pickupMinutes,
          ),
          transaction: tx,
        );
        stopRows.add(row);
      }

      final seatsByDay = {for (final d in days) d: ride.totalSeats};
      final confirmedByDay = {for (final d in days) d: 0};
      return RideWithStops(
        ride: ride,
        stops: stopRows,
        availableSeatsByDay: seatsByDay,
        confirmedCountByDay: confirmedByDay,
      );
    });
  }

  /// Lists all rides offered by a driver profile with per-day seat availability.
  Future<List<RideWithStops>> getRidesForDriver(
    Session session,
    int driverProfileId,
  ) async {
    final rides = await Ride.db.find(
      session,
      where: (t) => t.driverProfileId.equals(driverProfileId),
      orderBy: (t) => t.createdAt.desc(),
    );
    return _hydrateRides(session, rides);
  }

  /// Lists all active rides for a given campus with per-day seat availability.
  Future<List<RideWithStops>> getRidesForCampus(
    Session session,
    int campusId,
  ) async {
    final rides = await Ride.db.find(
      session,
      where: (t) => t.campusId.equals(campusId) & t.isActive.equals(true),
      orderBy: (t) => t.createdAt.desc(),
    );
    return _hydrateRides(session, rides);
  }

  /// Searches for exact ride matches using deterministic backend rules.
  /// Also reports how many alternatives "Make My Match" can explore.
  Future<RideSearchResponse> findRides(
    Session session,
    RideSearchQuery query,
  ) async {
    _validateSearchQuery(query);

    final candidates = await _loadCandidateRides(
      session,
      campusId: query.filterByCampus ? query.campusId : null,
    );
    final nearbyPairs = await NearbyStopPair.db.find(
      session,
      where: query.filterByCampus
          ? (t) => t.campusId.equals(query.campusId)
          : null,
    );

    final exactMatches = RideMatchingEngine.findExactMatches(
      query: query,
      candidateRides: candidates,
    );

    final alternatives = RideMatchingEngine.findAlternatives(
      query: query,
      candidateRides: candidates,
      nearbyStopPairs: nearbyPairs,
      exactMatches: exactMatches,
    );

    final message = exactMatches.isNotEmpty
        ? 'Found ${exactMatches.length} exact ${exactMatches.length == 1 ? 'match' : 'matches'} based on route order, pickup time, vehicle type, day overlap, and seat availability.'
        : 'No exact ride found. Let\'s explore alternatives.';

    return RideSearchResponse(
      exactMatches: exactMatches,
      hasExactMatches: exactMatches.isNotEmpty,
      alternativeCount: alternatives.length,
      message: message,
    );
  }

  /// Signature "Make My Match" endpoint: returns alternative rides outside the
  /// rider's exact time window (±15 min default) or via predefined nearby
  /// sample stops, with truthful adjustment notes.
  Future<MakeMyMatchResponse> makeMyMatch(
    Session session,
    RideSearchQuery query,
  ) async {
    _validateSearchQuery(query);

    final candidates = await _loadCandidateRides(
      session,
      campusId: query.filterByCampus ? query.campusId : null,
    );
    final nearbyPairs = await NearbyStopPair.db.find(
      session,
      where: query.filterByCampus
          ? (t) => t.campusId.equals(query.campusId)
          : null,
    );

    final exactMatches = RideMatchingEngine.findExactMatches(
      query: query,
      candidateRides: candidates,
    );
    final alternatives = RideMatchingEngine.findAlternatives(
      query: query,
      candidateRides: candidates,
      nearbyStopPairs: nearbyPairs,
      exactMatches: exactMatches,
    );

    final message = alternatives.isNotEmpty
        ? 'Showing ${alternatives.length} ${alternatives.length == 1 ? 'alternative' : 'alternatives'}. Review what would change before requesting.'
        : 'No suitable ride is available right now.';

    return MakeMyMatchResponse(
      alternatives: alternatives,
      hasAlternatives: alternatives.isNotEmpty,
      message: message,
    );
  }

  /// Creates a `pending` ride request for a specific ride and travel day.
  Future<RideRequest> createRideRequest(
    Session session, {
    required int rideId,
    required int riderProfileId,
    required String pickupStop,
    required String dropStop,
    required String travelDay,
    bool isAlternative = false,
    String? alternativeNote,
  }) async {
    final normDay = CommuteTime.normalizeDay(travelDay);
    if (!CommuteTime.allDays.contains(normDay)) {
      throw CommuteException(
        message: 'Invalid travel day selected.',
        code: 'INVALID_DAY',
      );
    }

    final ride = await Ride.db.findById(session, rideId);
    if (ride == null || !ride.isActive) {
      throw CommuteException(
        message: 'This ride is no longer available.',
        code: 'RIDE_NOT_FOUND',
      );
    }

    final rider = await DemoProfile.db.findById(session, riderProfileId);
    if (rider == null) {
      throw CommuteException(
        message: 'Rider demo profile not found.',
        code: 'PROFILE_NOT_FOUND',
      );
    }

    if (ride.driverProfileId == riderProfileId) {
      throw CommuteException(
        message: 'You cannot request a seat on your own ride.',
        code: 'SELF_REQUEST',
      );
    }

    final rideDays = CommuteTime.normalizeDays(ride.recurringDays);
    if (!rideDays.contains(normDay)) {
      throw CommuteException(
        message:
            'This ride does not operate on ${CommuteTime.displayDay(normDay)}.',
        code: 'DAY_NOT_OFFERED',
      );
    }

    final stops = await RideStop.db.find(
      session,
      where: (t) => t.rideId.equals(rideId),
      orderBy: (t) => t.stopOrder,
    );
    final stopMatch = RideMatchingEngine.findOrderedStops(
      stops,
      pickupStop,
      dropStop,
    );
    if (stopMatch == null) {
      throw CommuteException(
        message:
            'Selected pickup and drop stops do not appear in valid order on this ride.',
        code: 'INVALID_ROUTE_STOPS',
      );
    }

    // Prevent duplicate active request by same rider on same ride & day.
    final duplicate = await RideRequest.db.findFirstRow(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          t.riderProfileId.equals(riderProfileId) &
          t.travelDay.equals(normDay) &
          (t.status.equals(RideRequestStatus.pending) |
              t.status.equals(RideRequestStatus.confirmed)),
    );
    if (duplicate != null) {
      throw CommuteException(
        message:
            'You already have a ${duplicate.status.name} request for this ride on ${CommuteTime.displayDay(normDay)}.',
        code: 'DUPLICATE_REQUEST',
      );
    }

    // Check current seat availability for that day.
    final confirmedCount = await RideRequest.db.count(
      session,
      where: (t) =>
          t.rideId.equals(rideId) &
          t.travelDay.equals(normDay) &
          t.status.equals(RideRequestStatus.confirmed),
    );
    if (confirmedCount >= ride.totalSeats) {
      throw CommuteException(
        message:
            'No seat is available on ${CommuteTime.displayDay(normDay)} for this ride.',
        code: 'NO_SEAT_AVAILABLE',
      );
    }

    final tripDate = CommuteTime.upcomingDateForDay(normDay);

    return RideRequest.db.insertRow(
      session,
      RideRequest(
        requestKey: 'req-${const Uuid().v4()}',
        rideId: rideId,
        riderProfileId: riderProfileId,
        driverProfileId: ride.driverProfileId,
        riderName: rider.displayName,
        driverName: ride.driverName,
        campusId: ride.campusId,
        pickupStop: stopMatch.pickup.stopName,
        dropStop: stopMatch.drop.stopName,
        pickupMinutes: stopMatch.pickup.pickupMinutes,
        travelDay: normDay,
        tripDate: tripDate,
        rideType: ride.rideType,
        status: RideRequestStatus.pending,
        isAlternative: isAlternative,
        alternativeNote: alternativeNote?.trim().isEmpty ?? true
            ? null
            : alternativeNote!.trim(),
        driverMarkedComplete: false,
        riderMarkedComplete: false,
        pointsAwarded: false,
      ),
    );
  }

  /// Returns all ride requests sent by a rider profile.
  Future<List<RideRequest>> getRiderRequests(
    Session session,
    int riderProfileId,
  ) async {
    return RideRequest.db.find(
      session,
      where: (t) => t.riderProfileId.equals(riderProfileId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Returns all incoming/active ride requests for a driver profile.
  Future<List<RideRequest>> getDriverIncomingRequests(
    Session session,
    int driverProfileId,
  ) async {
    return RideRequest.db.find(
      session,
      where: (t) => t.driverProfileId.equals(driverProfileId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Driver accepts or declines a `pending` ride request.
  ///
  /// Uses a database transaction with `LockMode.forUpdate` on the parent [Ride]
  /// row to protect against simultaneous seat overbooking on PostgreSQL.
  Future<RideRequest> respondToRideRequest(
    Session session, {
    required int requestId,
    required int driverProfileId,
    required bool accept,
  }) async {
    return session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (request == null) {
        throw CommuteException(
          message: 'Ride request not found.',
          code: 'REQUEST_NOT_FOUND',
        );
      }

      if (request.driverProfileId != driverProfileId) {
        throw CommuteException(
          message: 'Only the driver of this ride can respond to the request.',
          code: 'UNAUTHORIZED_DRIVER',
        );
      }

      if (request.status != RideRequestStatus.pending) {
        throw CommuteException(
          message:
              'This request has already been marked ${request.status.name}.',
          code: 'REQUEST_NOT_PENDING',
        );
      }

      if (!accept) {
        return RideRequest.db.updateRow(
          session,
          request.copyWith(
            status: RideRequestStatus.declined,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }

      // Lock the parent ride row so two concurrent acceptances serialize.
      final ride = await Ride.db.findById(
        session,
        request.rideId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (ride == null || !ride.isActive) {
        throw CommuteException(
          message: 'This ride is no longer active.',
          code: 'RIDE_NOT_FOUND',
        );
      }

      final confirmedCount = await RideRequest.db.count(
        session,
        where: (t) =>
            t.rideId.equals(ride.id!) &
            t.travelDay.equals(request.travelDay) &
            t.status.equals(RideRequestStatus.confirmed),
        transaction: tx,
      );

      if (confirmedCount >= ride.totalSeats) {
        throw CommuteException(
          message:
              'No seat is left on ${CommuteTime.displayDay(request.travelDay)} for this ride.',
          code: 'NO_SEAT_AVAILABLE',
        );
      }

      return RideRequest.db.updateRow(
        session,
        request.copyWith(
          status: RideRequestStatus.confirmed,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });
  }

  /// Demo completion action.
  ///
  /// Both driver AND rider must mark a `confirmed` ride complete before it:
  /// 1. Transitions to `completed`.
  /// 2. Counts toward Commute Streaks.
  /// 3. Awards 10 Commute Points per participant (guarded against duplicates
  ///    both in transaction logic and by unique index `(profileId, rideRequestId)`).
  Future<RideRequest> markRideCompleted(
    Session session, {
    required int requestId,
    required int profileId,
  }) async {
    return session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (request == null) {
        throw CommuteException(
          message: 'Ride request not found.',
          code: 'REQUEST_NOT_FOUND',
        );
      }

      final isDriver = request.driverProfileId == profileId;
      final isRider = request.riderProfileId == profileId;
      if (!isDriver && !isRider) {
        throw CommuteException(
          message: 'Only participants of this ride can confirm completion.',
          code: 'UNAUTHORIZED_PARTICIPANT',
        );
      }

      if (request.status == RideRequestStatus.pending ||
          request.status == RideRequestStatus.declined) {
        throw CommuteException(
          message: 'Only confirmed rides can be marked completed.',
          code: 'RIDE_NOT_CONFIRMED',
        );
      }

      // Already completed — idempotent return (no duplicate awards).
      if (request.status == RideRequestStatus.completed &&
          request.pointsAwarded) {
        return request;
      }

      final driverDone = isDriver ? true : request.driverMarkedComplete;
      final riderDone = isRider ? true : request.riderMarkedComplete;
      final bothDone = driverDone && riderDone;
      final nowUtc = DateTime.now().toUtc();

      var updated = request.copyWith(
        driverMarkedComplete: driverDone,
        riderMarkedComplete: riderDone,
        status: bothDone ? RideRequestStatus.completed : request.status,
        completedAt: bothDone ? (request.completedAt ?? nowUtc) : null,
        updatedAt: nowUtc,
      );

      if (bothDone && !request.pointsAwarded) {
        // Award 10 Commute Points once to rider and once to driver.
        await _awardPointsOnce(
          session,
          tx: tx,
          profileId: request.riderProfileId,
          rideRequestId: request.id!,
          tripDate: request.tripDate,
          reason:
              'Completed ride: ${request.pickupStop} → ${request.dropStop} (${request.driverName})',
        );
        await _awardPointsOnce(
          session,
          tx: tx,
          profileId: request.driverProfileId,
          rideRequestId: request.id!,
          tripDate: request.tripDate,
          reason:
              'Completed ride: ${request.pickupStop} → ${request.dropStop} (${request.riderName})',
        );
        updated = updated.copyWith(pointsAwarded: true);
      }

      return RideRequest.db.updateRow(session, updated, transaction: tx);
    });
  }

  /// Builds the live weekly commute planner from actual persisted requests
  /// and live backend matching results.
  Future<List<PlannerDayEntry>> getWeeklyPlanner(
    Session session, {
    required int riderProfileId,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required RideType rideType,
    required List<String> selectedDays,
  }) async {
    final normSelected = CommuteTime.normalizeDays(selectedDays).toSet();
    final requests = await RideRequest.db.find(
      session,
      where: (t) => t.riderProfileId.equals(riderProfileId),
    );
    final candidates = await _loadCandidateRides(session, campusId: campusId);
    final nearbyPairs = await NearbyStopPair.db.find(
      session,
      where: (t) => t.campusId.equals(campusId),
    );

    final entries = <PlannerDayEntry>[];

    for (final day in CommuteTime.allDays) {
      final dayLabel = CommuteTime.displayDay(day);
      final dayRequests = requests
          .where((r) => CommuteTime.normalizeDay(r.travelDay) == day)
          .toList();

      final confirmed = dayRequests
          .where((r) => r.status == RideRequestStatus.confirmed)
          .toList();
      final pending = dayRequests
          .where((r) => r.status == RideRequestStatus.pending)
          .toList();

      if (confirmed.isNotEmpty) {
        final req = confirmed.first;
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.confirmed,
            statusLabel: 'Confirmed',
            summary:
                '${req.driverName} • ${req.pickupStop} → ${req.dropStop} at ${CommuteTime.formatMinutes(req.pickupMinutes)}',
            matchingRideCount: 0,
            pendingCount: pending.length,
            confirmedCount: confirmed.length,
            activeRequestId: req.id,
            pickupStop: req.pickupStop,
            dropStop: req.dropStop,
            pickupMinutes: req.pickupMinutes,
          ),
        );
        continue;
      }

      if (pending.isNotEmpty) {
        final req = pending.first;
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.pending,
            statusLabel: 'Pending request',
            summary:
                'Waiting for ${req.driverName} • ${req.pickupStop} → ${req.dropStop}',
            matchingRideCount: 0,
            pendingCount: pending.length,
            confirmedCount: 0,
            activeRequestId: req.id,
            pickupStop: req.pickupStop,
            dropStop: req.dropStop,
            pickupMinutes: req.pickupMinutes,
          ),
        );
        continue;
      }

      if (!normSelected.contains(day)) {
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.unselected,
            statusLabel: 'No trip selected',
            summary: 'Select $dayLabel in your commute schedule to check rides.',
            matchingRideCount: 0,
            pendingCount: 0,
            confirmedCount: 0,
          ),
        );
        continue;
      }

      final dayQuery = RideSearchQuery(
        campusId: campusId,
        filterByCampus: true,
        pickupStop: pickupStop,
        dropStop: dropStop,
        preferredStartMinutes: preferredStartMinutes,
        preferredEndMinutes: preferredEndMinutes,
        rideType: rideType,
        travelDays: [day],
        alternativeWindowMinutes:
            RideMatchingEngine.defaultAlternativeWindowMinutes,
      );

      if (pickupStop.trim().isEmpty ||
          dropStop.trim().isEmpty ||
          pickupStop.trim().toLowerCase() == dropStop.trim().toLowerCase()) {
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.noMatch,
            statusLabel: 'No ride found',
            summary: 'Set valid pickup and drop stops to search $dayLabel.',
            matchingRideCount: 0,
            pendingCount: 0,
            confirmedCount: 0,
          ),
        );
        continue;
      }

      final exact = RideMatchingEngine.findExactMatches(
        query: dayQuery,
        candidateRides: candidates,
      );
      if (exact.isNotEmpty) {
        final top = exact.first;
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.available,
            statusLabel: 'Match available',
            summary:
                '${exact.length} exact ${exact.length == 1 ? 'match' : 'matches'} (e.g. ${top.ride.ride.driverName} at ${CommuteTime.formatMinutes(top.pickupMinutes)})',
            matchingRideCount: exact.length,
            pendingCount: 0,
            confirmedCount: 0,
            pickupStop: top.pickupStop,
            dropStop: top.dropStop,
            pickupMinutes: top.pickupMinutes,
          ),
        );
        continue;
      }

      final alts = RideMatchingEngine.findAlternatives(
        query: dayQuery,
        candidateRides: candidates,
        nearbyStopPairs: nearbyPairs,
      );
      if (alts.isNotEmpty) {
        final topAlt = alts.first;
        entries.add(
          PlannerDayEntry(
            day: day,
            status: PlannerDayStatus.alternative,
            statusLabel: 'Alternative suggested',
            summary:
                '${alts.length} Make My Match ${alts.length == 1 ? 'option' : 'options'} (e.g. ${topAlt.ride.ride.driverName} at ${CommuteTime.formatMinutes(topAlt.pickupMinutes)})',
            matchingRideCount: alts.length,
            pendingCount: 0,
            confirmedCount: 0,
            pickupStop: topAlt.pickupStop,
            dropStop: topAlt.dropStop,
            pickupMinutes: topAlt.pickupMinutes,
          ),
        );
        continue;
      }

      entries.add(
        PlannerDayEntry(
          day: day,
          status: PlannerDayStatus.noMatch,
          statusLabel: 'No ride found',
          summary:
              'No exact ride or nearby alternative found for $dayLabel.',
          matchingRideCount: 0,
          pendingCount: 0,
          confirmedCount: 0,
        ),
      );
    }

    return entries;
  }

  /// Saves an unmatched ride request (general pickup area only, never exact home address).
  Future<SavedUnmatchedRequest> saveUnmatchedRequest(
    Session session, {
    required int riderProfileId,
    required int campusId,
    required String pickupArea,
    required String dropStop,
    required int preferredStartMinutes,
    required int preferredEndMinutes,
    required RideType rideType,
    required List<String> travelDays,
  }) async {
    final rider = await DemoProfile.db.findById(session, riderProfileId);
    if (rider == null) {
      throw CommuteException(
        message: 'Rider demo profile not found.',
        code: 'PROFILE_NOT_FOUND',
      );
    }
    final campus = await Campus.db.findById(session, campusId);
    if (campus == null) {
      throw CommuteException(
        message: 'Campus not found.',
        code: 'CAMPUS_NOT_FOUND',
      );
    }
    final days = CommuteTime.normalizeDays(travelDays);
    if (days.isEmpty) {
      throw CommuteException(
        message: 'Please select at least one travel day.',
        code: 'MISSING_DAYS',
      );
    }
    if (pickupArea.trim().isEmpty || dropStop.trim().isEmpty) {
      throw CommuteException(
        message: 'Pickup area and destination stop are required.',
        code: 'MISSING_STOPS',
      );
    }
    if (preferredStartMinutes > preferredEndMinutes) {
      throw CommuteException(
        message: 'Preferred start time must be before or equal to end time.',
        code: 'INVALID_TIME_WINDOW',
      );
    }

    return SavedUnmatchedRequest.db.insertRow(
      session,
      SavedUnmatchedRequest(
        requestKey: 'saved-${const Uuid().v4()}',
        riderProfileId: riderProfileId,
        riderName: rider.displayName,
        campusId: campusId,
        campusName: campus.name,
        pickupArea: pickupArea.trim(),
        dropStop: dropStop.trim(),
        preferredStartMinutes: preferredStartMinutes,
        preferredEndMinutes: preferredEndMinutes,
        rideType: rideType,
        travelDays: days,
      ),
    );
  }

  /// Returns saved unmatched requests owned by a rider.
  Future<List<SavedUnmatchedRequest>> getSavedRequestsForRider(
    Session session,
    int riderProfileId,
  ) async {
    return SavedUnmatchedRequest.db.find(
      session,
      where: (t) => t.riderProfileId.equals(riderProfileId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Aggregate, privacy-friendly area-level demand summary for drivers.
  /// Never exposes exact home addresses, names, or personal identifiers.
  Future<List<AreaDemandSummary>> getAreaDemandSummary(
    Session session,
    int campusId,
  ) async {
    final saved = await SavedUnmatchedRequest.db.find(
      session,
      where: (t) => t.campusId.equals(campusId),
    );

    final counts = <String, int>{};
    for (final req in saved) {
      for (final day in CommuteTime.normalizeDays(req.travelDays)) {
        final key = '${req.pickupArea.trim()}||$day';
        counts[key] = (counts[key] ?? 0) + 1;
      }
    }

    final summaries = <AreaDemandSummary>[];
    for (final entry in counts.entries) {
      final parts = entry.key.split('||');
      final area = parts[0];
      final day = parts[1];
      final count = entry.value;
      final label = CommuteTime.displayDay(day);
      final noun = count == 1 ? 'demo user is' : 'demo users are';
      summaries.add(
        AreaDemandSummary(
          campusId: campusId,
          pickupArea: area,
          travelDay: day,
          requestCount: count,
          summaryText: '$count $noun looking for a ride from $area on $label.',
        ),
      );
    }

    summaries.sort((a, b) {
      final cnt = b.requestCount.compareTo(a.requestCount);
      if (cnt != 0) return cnt;
      return a.pickupArea.compareTo(b.pickupArea);
    });
    return summaries;
  }

  /// Computes live Commute Streak, Commute Points, and badge status for a profile.
  Future<StreakRewardSummary> getStreakAndRewards(
    Session session,
    int profileId,
  ) async {
    final requests = await RideRequest.db.find(
      session,
      where: (t) =>
          t.riderProfileId.equals(profileId) |
          t.driverProfileId.equals(profileId),
    );
    final ledger = await RewardLedgerEntry.db.find(
      session,
      where: (t) => t.profileId.equals(profileId),
      orderBy: (t) => t.awardedAt.desc(),
    );

    return RideMatchingEngine.computeStreakAndRewards(
      profileId: profileId,
      profileRequests: requests,
      ledgerEntries: ledger,
    );
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  void _validateSearchQuery(RideSearchQuery query) {
    if (query.pickupStop.trim().isEmpty || query.dropStop.trim().isEmpty) {
      throw CommuteException(
        message: 'Please select both a pickup stop and a drop stop.',
        code: 'MISSING_STOPS',
      );
    }
    if (query.pickupStop.trim().toLowerCase() ==
        query.dropStop.trim().toLowerCase()) {
      throw CommuteException(
        message: 'Pickup stop and drop stop cannot be identical.',
        code: 'IDENTICAL_STOPS',
      );
    }
    if (query.preferredStartMinutes > query.preferredEndMinutes) {
      throw CommuteException(
        message:
            'Preferred start time must be earlier than or equal to end time.',
        code: 'INVALID_TIME_WINDOW',
      );
    }
    if (CommuteTime.normalizeDays(query.travelDays).isEmpty) {
      throw CommuteException(
        message: 'Please select at least one travel day.',
        code: 'MISSING_DAYS',
      );
    }
  }

  Future<List<RideWithStops>> _loadCandidateRides(
    Session session, {
    int? campusId,
  }) async {
    final rides = await Ride.db.find(
      session,
      where: (t) => campusId != null
          ? (t.campusId.equals(campusId) & t.isActive.equals(true))
          : t.isActive.equals(true),
      orderBy: (t) => t.id,
    );
    return _hydrateRides(session, rides);
  }

  Future<List<RideWithStops>> _hydrateRides(
    Session session,
    List<Ride> rides,
  ) async {
    if (rides.isEmpty) return [];

    final rideIds = rides.map((r) => r.id!).toSet();
    final allStops = await RideStop.db.find(
      session,
      where: (t) => t.rideId.inSet(rideIds),
      orderBy: (t) => t.stopOrder,
    );
    final allConfirmed = await RideRequest.db.find(
      session,
      where: (t) =>
          t.rideId.inSet(rideIds) &
          t.status.equals(RideRequestStatus.confirmed),
    );

    final stopsByRide = <int, List<RideStop>>{};
    for (final stop in allStops) {
      stopsByRide.putIfAbsent(stop.rideId, () => []).add(stop);
    }

    final confirmedCounts = <String, int>{};
    for (final req in allConfirmed) {
      final day = CommuteTime.normalizeDay(req.travelDay);
      final key = '${req.rideId}||$day';
      confirmedCounts[key] = (confirmedCounts[key] ?? 0) + 1;
    }

    return rides.map((ride) {
      final stops = stopsByRide[ride.id!] ?? const <RideStop>[];
      final availableByDay = <String, int>{};
      final confirmedByDay = <String, int>{};

      for (final rawDay in CommuteTime.normalizeDays(ride.recurringDays)) {
        final c = confirmedCounts['${ride.id!}||$rawDay'] ?? 0;
        confirmedByDay[rawDay] = c;
        final rem = ride.totalSeats - c;
        availableByDay[rawDay] = rem < 0 ? 0 : rem;
      }

      return RideWithStops(
        ride: ride,
        stops: stops,
        availableSeatsByDay: availableByDay,
        confirmedCountByDay: confirmedByDay,
      );
    }).toList();
  }

  Future<void> _awardPointsOnce(
    Session session, {
    required Transaction tx,
    required int profileId,
    required int rideRequestId,
    required String tripDate,
    required String reason,
  }) async {
    final existing = await RewardLedgerEntry.db.findFirstRow(
      session,
      where: (t) =>
          t.profileId.equals(profileId) &
          t.rideRequestId.equals(rideRequestId),
      transaction: tx,
    );
    if (existing != null) return;

    await RewardLedgerEntry.db.insertRow(
      session,
      RewardLedgerEntry(
        profileId: profileId,
        rideRequestId: rideRequestId,
        points: RideMatchingEngine.pointsPerCompletedRide,
        tripDate: tripDate,
        reason: reason,
      ),
      transaction: tx,
    );
  }
}
