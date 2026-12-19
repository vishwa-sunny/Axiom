import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../commute_time.dart';
import '../matching/ride_matching_engine.dart';

/// Repeatable, idempotent sample data seeder for Commute IQ hackathon demos.
///
/// Every seeded entity uses a unique key (`code`, `demoKey`, `rideKey`,
/// `requestKey`, composite indexes) so running this multiple times never
/// creates duplicates.
///
/// All names, routes, timings, and profiles are clearly labeled as demo data.
class CommuteDemoSeed {
  CommuteDemoSeed._();

  static Future<void> ensureSeeded(Session session) async {
    final demoCollege = await _upsertCampus(
      session,
      code: 'demo-college',
      name: 'Demo College',
      city: 'Hyderabad (Demo Corridor)',
    );
    final horizonCampus = await _upsertCampus(
      session,
      code: 'horizon-tech',
      name: 'Horizon Tech Campus',
      city: 'Hyderabad (Demo Corridor)',
    );

    // Predefined stops for Demo College corridor.
    await _upsertCampusStops(session, demoCollege.id!, [
      ('Medchal', 'Medchal', 0),
      ('Kompally', 'Kompally', 1),
      ('Suchitra', 'Suchitra / Alwal', 2),
      ('Alwal Cross', 'Suchitra / Alwal', 3),
      ('Bowenpally', 'Bowenpally', 4),
      ('Demo College', 'Campus', 5),
    ]);

    // Predefined stops for Horizon Tech Campus corridor.
    await _upsertCampusStops(session, horizonCampus.id!, [
      ('Gachibowli', 'Gachibowli', 0),
      ('Madhapur', 'Madhapur', 1),
      ('Hitech City', 'Hitech City', 2),
      ('Horizon Tech Campus', 'Campus', 3),
    ]);

    // Predefined nearby sample stop pair for Make My Match demonstration.
    await _upsertNearbyPair(
      session,
      campusId: demoCollege.id!,
      stopName: 'Suchitra',
      nearbyStopName: 'Alwal Cross',
      note: 'Nearby sample stop in the same corridor (illustrative data only).',
    );

    // Demo profiles — NEVER labeled as "verified".
    final meghana = await _upsertProfile(
      session,
      demoKey: 'driver-meghana',
      displayName: 'Meghana',
      roleMode: UserRoleMode.driver,
      campusId: demoCollege.id!,
      campusName: demoCollege.name,
      departmentLabel: 'CSE • Demo Driver',
      vehiclePreference: RideType.car,
      avatarInitials: 'MG',
      accentHex: '#14B8A6',
      bioNote: 'Demo driver commuting Mon, Wed, Fri from Medchal corridor.',
    );

    final ananya = await _upsertProfile(
      session,
      demoKey: 'rider-ananya',
      displayName: 'Ananya',
      roleMode: UserRoleMode.rider,
      campusId: demoCollege.id!,
      campusName: demoCollege.name,
      departmentLabel: 'ECE • Demo Rider',
      vehiclePreference: RideType.car,
      avatarInitials: 'AN',
      accentHex: '#F59E0B',
      bioNote: 'Demo rider looking for Kompally to Demo College carpools.',
    );

    final vikram = await _upsertProfile(
      session,
      demoKey: 'driver-vikram',
      displayName: 'Vikram',
      roleMode: UserRoleMode.driver,
      campusId: demoCollege.id!,
      campusName: demoCollege.name,
      departmentLabel: 'ME • Demo Driver',
      vehiclePreference: RideType.bike,
      avatarInitials: 'VK',
      accentHex: '#38BDF8',
      bioNote: 'Demo bike commuter riding Mon, Wed, Fri via Bowenpally.',
    );

    final arjun = await _upsertProfile(
      session,
      demoKey: 'driver-arjun',
      displayName: 'Arjun',
      roleMode: UserRoleMode.driver,
      campusId: demoCollege.id!,
      campusName: demoCollege.name,
      departmentLabel: 'IT • Demo Driver',
      vehiclePreference: RideType.car,
      avatarInitials: 'AR',
      accentHex: '#818CF8',
      bioNote: 'Demo driver covering flexible morning times and Alwal Cross.',
    );

    final kavya = await _upsertProfile(
      session,
      demoKey: 'rider-kavya',
      displayName: 'Kavya',
      roleMode: UserRoleMode.rider,
      campusId: demoCollege.id!,
      campusName: demoCollege.name,
      departmentLabel: 'CSE • Demo Rider',
      vehiclePreference: RideType.car,
      avatarInitials: 'KV',
      accentHex: '#FB7185',
      bioNote: 'Demo rider commuting on Thursday and Friday.',
    );

    final rohan = await _upsertProfile(
      session,
      demoKey: 'driver-rohan',
      displayName: 'Rohan',
      roleMode: UserRoleMode.driver,
      campusId: horizonCampus.id!,
      campusName: horizonCampus.name,
      departmentLabel: 'AI • Demo Driver',
      vehiclePreference: RideType.car,
      avatarInitials: 'RH',
      accentHex: '#34D399',
      bioNote: 'Demo driver serving Horizon Tech Campus (separate campus demo).',
    );

    // ------------------------------------------------------------------
    // Demo Rides covering all hackathon scenarios
    // ------------------------------------------------------------------

    // 1. Exact + Partial-Route Match:
    // Medchal (7:50 AM) -> Kompally (8:10 AM) -> Suchitra (8:22 AM) -> Demo College (8:45 AM)
    // Days: Mon, Wed, Fri | 2 seats | Car
    final meghanaCarRide = await _upsertRide(
      session,
      rideKey: 'demo-ride-meghana-car',
      driver: meghana,
      campus: demoCollege,
      rideType: RideType.car,
      totalSeats: 2,
      recurringDays: ['monday', 'wednesday', 'friday'],
      notes: 'Morning campus commute (illustrative sample timings).',
      stops: [
        ('Medchal', 7 * 60 + 50), // 7:50 AM
        ('Kompally', 8 * 60 + 10), // 8:10 AM
        ('Suchitra', 8 * 60 + 22), // 8:22 AM
        ('Demo College', 8 * 60 + 45), // 8:45 AM
      ],
    );

    // 2. Time-based Alternative (+5 min after 8:10 AM) + Nearby Sample Stop (Alwal Cross):
    // Medchal (7:55 AM) -> Kompally (8:15 AM) -> Alwal Cross (8:25 AM) -> Demo College (8:48 AM)
    // Days: Mon, Tue, Thu | 3 seats | Car
    await _upsertRide(
      session,
      rideKey: 'demo-ride-arjun-flex',
      driver: arjun,
      campus: demoCollege,
      rideType: RideType.car,
      totalSeats: 3,
      recurringDays: ['monday', 'tuesday', 'thursday'],
      notes:
          'Slightly later departure via Alwal Cross (illustrative sample timings).',
      stops: [
        ('Medchal', 7 * 60 + 55), // 7:55 AM
        ('Kompally', 8 * 60 + 15), // 8:15 AM
        ('Alwal Cross', 8 * 60 + 25), // 8:25 AM
        ('Demo College', 8 * 60 + 48), // 8:48 AM
      ],
    );

    // 3. Full Ride (0 available seats on Thursday once Kavya is confirmed):
    // Kompally (8:05 AM) -> Suchitra (8:18 AM) -> Demo College (8:40 AM)
    // Days: Thursday | 1 seat | Car
    final arjunFullRide = await _upsertRide(
      session,
      rideKey: 'demo-ride-arjun-full-thu',
      driver: arjun,
      campus: demoCollege,
      rideType: RideType.car,
      totalSeats: 1,
      recurringDays: ['thursday'],
      notes: '1-seat carpool demo (already booked on Thursday).',
      stops: [
        ('Kompally', 8 * 60 + 5), // 8:05 AM
        ('Suchitra', 8 * 60 + 18), // 8:18 AM
        ('Demo College', 8 * 60 + 40), // 8:40 AM
      ],
    );

    // 4. Bike ride (vehicle mismatch demo when searching Car):
    // Medchal (8:00 AM) -> Kompally (8:12 AM) -> Bowenpally (8:30 AM) -> Demo College (8:50 AM)
    // Days: Mon, Wed, Fri | 1 seat | Bike
    await _upsertRide(
      session,
      rideKey: 'demo-ride-vikram-bike',
      driver: vikram,
      campus: demoCollege,
      rideType: RideType.bike,
      totalSeats: 1,
      recurringDays: ['monday', 'wednesday', 'friday'],
      notes: 'Demo bike pool via Bowenpally (1 pillion seat).',
      stops: [
        ('Medchal', 8 * 60), // 8:00 AM
        ('Kompally', 8 * 60 + 12), // 8:12 AM
        ('Bowenpally', 8 * 60 + 30), // 8:30 AM
        ('Demo College', 8 * 60 + 50), // 8:50 AM
      ],
    );

    // 5. Separate campus ride (Horizon Tech Campus discovery demo):
    await _upsertRide(
      session,
      rideKey: 'demo-ride-rohan-horizon',
      driver: rohan,
      campus: horizonCampus,
      rideType: RideType.car,
      totalSeats: 3,
      recurringDays: ['monday', 'wednesday', 'friday'],
      notes: 'Horizon Tech Campus sample carpool.',
      stops: [
        ('Gachibowli', 8 * 60), // 8:00 AM
        ('Madhapur', 8 * 60 + 15), // 8:15 AM
        ('Horizon Tech Campus', 8 * 60 + 40), // 8:40 AM
      ],
    );

    // ------------------------------------------------------------------
    // Demo Ride Requests
    // ------------------------------------------------------------------

    // Confirmed booking that fills Arjun's 1-seat Thursday ride.
    await _upsertRequest(
      session,
      requestKey: 'demo-req-kavya-thu-full',
      ride: arjunFullRide,
      rider: kavya,
      driver: arjun,
      campusId: demoCollege.id!,
      pickupStop: 'Kompally',
      dropStop: 'Demo College',
      pickupMinutes: 8 * 60 + 5,
      travelDay: 'thursday',
      tripDate: CommuteTime.upcomingDateForDay('thursday'),
      status: RideRequestStatus.confirmed,
      driverMarkedComplete: false,
      riderMarkedComplete: false,
      pointsAwarded: false,
    );

    // Pending request: Kavya -> Meghana on Friday.
    await _upsertRequest(
      session,
      requestKey: 'demo-req-kavya-fri-pending',
      ride: meghanaCarRide,
      rider: kavya,
      driver: meghana,
      campusId: demoCollege.id!,
      pickupStop: 'Kompally',
      dropStop: 'Demo College',
      pickupMinutes: 8 * 60 + 10,
      travelDay: 'friday',
      tripDate: CommuteTime.upcomingDateForDay('friday'),
      status: RideRequestStatus.pending,
      driverMarkedComplete: false,
      riderMarkedComplete: false,
      pointsAwarded: false,
    );

    // Completed ride (yesterday IST) — demonstrates First Shared Ride badge + 10 pts each.
    final yesterdayIso = CommuteTime.daysAgoIstDateString(1);
    final completedReq = await _upsertRequest(
      session,
      requestKey: 'demo-req-ananya-completed-yesterday',
      ride: meghanaCarRide,
      rider: ananya,
      driver: meghana,
      campusId: demoCollege.id!,
      pickupStop: 'Kompally',
      dropStop: 'Demo College',
      pickupMinutes: 8 * 60 + 10,
      travelDay: 'monday',
      tripDate: yesterdayIso,
      status: RideRequestStatus.completed,
      driverMarkedComplete: true,
      riderMarkedComplete: true,
      pointsAwarded: true,
      completedAt: DateTime.now().toUtc().subtract(const Duration(days: 1)),
    );

    // Award points idempotently to both Ananya and Meghana.
    await _upsertRewardLedger(
      session,
      profileId: ananya.id!,
      rideRequestId: completedReq.id!,
      points: RideMatchingEngine.pointsPerCompletedRide,
      tripDate: yesterdayIso,
      reason: 'Completed demo ride: Kompally → Demo College (Meghana)',
    );
    await _upsertRewardLedger(
      session,
      profileId: meghana.id!,
      rideRequestId: completedReq.id!,
      points: RideMatchingEngine.pointsPerCompletedRide,
      tripDate: yesterdayIso,
      reason: 'Completed demo ride: Kompally → Demo College (Ananya)',
    );

    // ------------------------------------------------------------------
    // Demo Saved Unmatched Requests (aggregate area demand demo)
    // ------------------------------------------------------------------
    await _upsertSavedRequest(
      session,
      requestKey: 'demo-saved-kompally-1',
      rider: ananya,
      campus: demoCollege,
      pickupArea: 'Kompally',
      dropStop: 'Demo College',
      startMinutes: 7 * 60 + 30,
      endMinutes: 7 * 60 + 45,
      rideType: RideType.car,
      days: ['wednesday'],
    );
    await _upsertSavedRequest(
      session,
      requestKey: 'demo-saved-kompally-2',
      rider: kavya,
      campus: demoCollege,
      pickupArea: 'Kompally',
      dropStop: 'Demo College',
      startMinutes: 9 * 60,
      endMinutes: 9 * 60 + 20,
      rideType: RideType.car,
      days: ['wednesday'],
    );
    await _upsertSavedRequest(
      session,
      requestKey: 'demo-saved-kompally-3',
      rider: vikram,
      campus: demoCollege,
      pickupArea: 'Kompally',
      dropStop: 'Demo College',
      startMinutes: 7 * 60 + 15,
      endMinutes: 7 * 60 + 30,
      rideType: RideType.car,
      days: ['wednesday'],
    );
    await _upsertSavedRequest(
      session,
      requestKey: 'demo-saved-bowenpally-1',
      rider: kavya,
      campus: demoCollege,
      pickupArea: 'Bowenpally',
      dropStop: 'Demo College',
      startMinutes: 8 * 60,
      endMinutes: 8 * 60 + 20,
      rideType: RideType.car,
      days: ['tuesday'],
    );
  }

  static Future<Campus> _upsertCampus(
    Session session, {
    required String code,
    required String name,
    required String city,
  }) async {
    final existing = await Campus.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code),
    );
    if (existing != null) return existing;
    return Campus.db.insertRow(
      session,
      Campus(code: code, name: name, city: city, isDemo: true),
    );
  }

  static Future<void> _upsertCampusStops(
    Session session,
    int campusId,
    List<(String, String, int)> stops,
  ) async {
    for (final (stopName, areaGroup, order) in stops) {
      final existing = await CampusStop.db.findFirstRow(
        session,
        where: (t) =>
            t.campusId.equals(campusId) & t.stopName.equals(stopName),
      );
      if (existing == null) {
        await CampusStop.db.insertRow(
          session,
          CampusStop(
            campusId: campusId,
            stopName: stopName,
            areaGroup: areaGroup,
            sortOrder: order,
            isDemo: true,
          ),
        );
      }
    }
  }

  static Future<void> _upsertNearbyPair(
    Session session, {
    required int campusId,
    required String stopName,
    required String nearbyStopName,
    required String note,
  }) async {
    final existing = await NearbyStopPair.db.findFirstRow(
      session,
      where: (t) =>
          t.campusId.equals(campusId) &
          t.stopName.equals(stopName) &
          t.nearbyStopName.equals(nearbyStopName),
    );
    if (existing == null) {
      await NearbyStopPair.db.insertRow(
        session,
        NearbyStopPair(
          campusId: campusId,
          stopName: stopName,
          nearbyStopName: nearbyStopName,
          note: note,
          isDemo: true,
        ),
      );
    }
  }

  static Future<DemoProfile> _upsertProfile(
    Session session, {
    required String demoKey,
    required String displayName,
    required UserRoleMode roleMode,
    required int campusId,
    required String campusName,
    required String departmentLabel,
    required RideType? vehiclePreference,
    required String avatarInitials,
    required String accentHex,
    required String bioNote,
  }) async {
    final existing = await DemoProfile.db.findFirstRow(
      session,
      where: (t) => t.demoKey.equals(demoKey),
    );
    if (existing != null) return existing;
    return DemoProfile.db.insertRow(
      session,
      DemoProfile(
        demoKey: demoKey,
        displayName: displayName,
        roleMode: roleMode,
        campusId: campusId,
        campusName: campusName,
        departmentLabel: departmentLabel,
        vehiclePreference: vehiclePreference,
        avatarInitials: avatarInitials,
        accentHex: accentHex,
        bioNote: bioNote,
        isDemo: true,
      ),
    );
  }

  static Future<Ride> _upsertRide(
    Session session, {
    required String rideKey,
    required DemoProfile driver,
    required Campus campus,
    required RideType rideType,
    required int totalSeats,
    required List<String> recurringDays,
    required String notes,
    required List<(String, int)> stops,
  }) async {
    var ride = await Ride.db.findFirstRow(
      session,
      where: (t) => t.rideKey.equals(rideKey),
    );
    ride ??= await Ride.db.insertRow(
      session,
      Ride(
        rideKey: rideKey,
        driverProfileId: driver.id!,
        campusId: campus.id!,
        driverName: driver.displayName,
        campusName: campus.name,
        rideType: rideType,
        totalSeats: totalSeats,
        recurringDays: CommuteTime.normalizeDays(recurringDays),
        notes: notes,
        isDemo: true,
        isActive: true,
      ),
    );

    for (var i = 0; i < stops.length; i++) {
      final (stopName, minutes) = stops[i];
      final existingStop = await RideStop.db.findFirstRow(
        session,
        where: (t) => t.rideId.equals(ride!.id!) & t.stopOrder.equals(i),
      );
      if (existingStop == null) {
        await RideStop.db.insertRow(
          session,
          RideStop(
            rideId: ride.id!,
            stopName: stopName,
            stopOrder: i,
            pickupMinutes: minutes,
          ),
        );
      }
    }
    return ride;
  }

  static Future<RideRequest> _upsertRequest(
    Session session, {
    required String requestKey,
    required Ride ride,
    required DemoProfile rider,
    required DemoProfile driver,
    required int campusId,
    required String pickupStop,
    required String dropStop,
    required int pickupMinutes,
    required String travelDay,
    required String tripDate,
    required RideRequestStatus status,
    required bool driverMarkedComplete,
    required bool riderMarkedComplete,
    required bool pointsAwarded,
    DateTime? completedAt,
  }) async {
    final existing = await RideRequest.db.findFirstRow(
      session,
      where: (t) => t.requestKey.equals(requestKey),
    );
    if (existing != null) return existing;
    return RideRequest.db.insertRow(
      session,
      RideRequest(
        requestKey: requestKey,
        rideId: ride.id!,
        riderProfileId: rider.id!,
        driverProfileId: driver.id!,
        riderName: rider.displayName,
        driverName: driver.displayName,
        campusId: campusId,
        pickupStop: pickupStop,
        dropStop: dropStop,
        pickupMinutes: pickupMinutes,
        travelDay: travelDay,
        tripDate: tripDate,
        rideType: ride.rideType,
        status: status,
        isAlternative: false,
        driverMarkedComplete: driverMarkedComplete,
        riderMarkedComplete: riderMarkedComplete,
        pointsAwarded: pointsAwarded,
        completedAt: completedAt,
      ),
    );
  }

  static Future<void> _upsertRewardLedger(
    Session session, {
    required int profileId,
    required int rideRequestId,
    required int points,
    required String tripDate,
    required String reason,
  }) async {
    final existing = await RewardLedgerEntry.db.findFirstRow(
      session,
      where: (t) =>
          t.profileId.equals(profileId) &
          t.rideRequestId.equals(rideRequestId),
    );
    if (existing == null) {
      await RewardLedgerEntry.db.insertRow(
        session,
        RewardLedgerEntry(
          profileId: profileId,
          rideRequestId: rideRequestId,
          points: points,
          tripDate: tripDate,
          reason: reason,
        ),
      );
    }
  }

  static Future<void> _upsertSavedRequest(
    Session session, {
    required String requestKey,
    required DemoProfile rider,
    required Campus campus,
    required String pickupArea,
    required String dropStop,
    required int startMinutes,
    required int endMinutes,
    required RideType rideType,
    required List<String> days,
  }) async {
    final existing = await SavedUnmatchedRequest.db.findFirstRow(
      session,
      where: (t) => t.requestKey.equals(requestKey),
    );
    if (existing == null) {
      await SavedUnmatchedRequest.db.insertRow(
        session,
        SavedUnmatchedRequest(
          requestKey: requestKey,
          riderProfileId: rider.id!,
          riderName: rider.displayName,
          campusId: campus.id!,
          campusName: campus.name,
          pickupArea: pickupArea,
          dropStop: dropStop,
          preferredStartMinutes: startMinutes,
          preferredEndMinutes: endMinutes,
          rideType: rideType,
          travelDays: CommuteTime.normalizeDays(days),
        ),
      );
    }
  }
}
