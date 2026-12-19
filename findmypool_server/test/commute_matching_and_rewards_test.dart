import 'package:findmypool_server/src/commute/matching/ride_matching_engine.dart';
import 'package:findmypool_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  RideWithStops buildRide({
    int id = 1,
    int campusId = 1,
    String driverName = 'Meghana',
    RideType rideType = RideType.car,
    int totalSeats = 2,
    List<String> days = const ['monday', 'wednesday', 'friday'],
    Map<String, int>? availableSeatsByDay,
    List<(String, int)>? stops,
  }) {
    final rideStops = stops ??
        [
          ('Medchal', 7 * 60 + 50), // 7:50 AM
          ('Kompally', 8 * 60 + 10), // 8:10 AM
          ('Suchitra', 8 * 60 + 22), // 8:22 AM
          ('Demo College', 8 * 60 + 45), // 8:45 AM
        ];

    return RideWithStops(
      ride: Ride(
        id: id,
        rideKey: 'ride-$id',
        driverProfileId: 100 + id,
        campusId: campusId,
        driverName: driverName,
        campusName: 'Demo College',
        rideType: rideType,
        totalSeats: totalSeats,
        recurringDays: days,
        isDemo: true,
        isActive: true,
      ),
      stops: [
        for (var i = 0; i < rideStops.length; i++)
          RideStop(
            id: i + 1,
            rideId: id,
            stopName: rideStops[i].$1,
            stopOrder: i,
            pickupMinutes: rideStops[i].$2,
          ),
      ],
      availableSeatsByDay: availableSeatsByDay ??
          {for (final d in days) d: totalSeats},
      confirmedCountByDay: {for (final d in days) d: 0},
    );
  }

  RideRequest buildRequest({
    required int id,
    required String tripDate,
    RideRequestStatus status = RideRequestStatus.completed,
    bool driverDone = true,
    bool riderDone = true,
    bool pointsAwarded = true,
  }) {
    return RideRequest(
      id: id,
      requestKey: 'req-$id',
      rideId: 1,
      riderProfileId: 10,
      driverProfileId: 20,
      riderName: 'Ananya',
      driverName: 'Meghana',
      campusId: 1,
      pickupStop: 'Kompally',
      dropStop: 'Demo College',
      pickupMinutes: 8 * 60 + 10,
      travelDay: 'monday',
      tripDate: tripDate,
      rideType: RideType.car,
      status: status,
      isAlternative: false,
      driverMarkedComplete: driverDone,
      riderMarkedComplete: riderDone,
      pointsAwarded: pointsAwarded,
    );
  }

  RewardLedgerEntry buildLedger({
    required int id,
    required int rideRequestId,
    required String tripDate,
    int points = 10,
  }) {
    return RewardLedgerEntry(
      id: id,
      profileId: 10,
      rideRequestId: rideRequestId,
      points: points,
      tripDate: tripDate,
      reason: 'Completed demo ride',
    );
  }

  group('RideMatchingEngine — Matching Rules', () {
    test('1. Exact route, pickup-time, and recurring-day match', () {
      final ride = buildRide();
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Medchal',
        dropStop: 'Demo College',
        preferredStartMinutes: 7 * 60 + 40,
        preferredEndMinutes: 8 * 60,
        rideType: RideType.car,
        travelDays: ['monday', 'wednesday'],
      );

      final matches = RideMatchingEngine.findExactMatches(
        query: query,
        candidateRides: [ride],
      );

      expect(matches, hasLength(1));
      expect(matches.first.kind, MatchKind.exact);
      expect(matches.first.matchingDays, ['monday', 'wednesday']);
      expect(matches.first.unmatchedDays, isEmpty);
      expect(matches.first.pickupMinutes, 7 * 60 + 50);
      expect(matches.first.explanations, isNotEmpty);
    });

    test('2. Rider joins partway through route (partial-route match)', () {
      final ride = buildRide();
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60,
        preferredEndMinutes: 8 * 60 + 20,
        rideType: RideType.car,
        travelDays: ['monday', 'wednesday'],
      );

      final matches = RideMatchingEngine.findExactMatches(
        query: query,
        candidateRides: [ride],
      );

      expect(matches, hasLength(1));
      expect(matches.first.pickupStop, 'Kompally');
      expect(matches.first.pickupMinutes, 8 * 60 + 10);
      expect(
        matches.first.explanations.any((e) => e.contains('partial-route')),
        isTrue,
      );
    });

    test('3. Pickup and drop in wrong order does not match', () {
      final ride = buildRide();
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Suchitra',
        dropStop: 'Kompally',
        preferredStartMinutes: 7 * 60,
        preferredEndMinutes: 9 * 60,
        rideType: RideType.car,
        travelDays: ['monday'],
      );

      final matches = RideMatchingEngine.findExactMatches(
        query: query,
        candidateRides: [ride],
      );
      expect(matches, isEmpty);
    });

    test('4. Vehicle type mismatch does not match', () {
      final carRide = buildRide(rideType: RideType.car);
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60,
        preferredEndMinutes: 8 * 60 + 20,
        rideType: RideType.bike,
        travelDays: ['monday'],
      );

      expect(
        RideMatchingEngine.findExactMatches(
          query: query,
          candidateRides: [carRide],
        ),
        isEmpty,
      );
    });

    test('5. No available seat excludes day / ride', () {
      final fullRide = buildRide(
        availableSeatsByDay: {'monday': 0, 'wednesday': 0, 'friday': 1},
      );
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60,
        preferredEndMinutes: 8 * 60 + 20,
        rideType: RideType.car,
        travelDays: ['monday', 'wednesday'],
      );

      expect(
        RideMatchingEngine.findExactMatches(
          query: query,
          candidateRides: [fullRide],
        ),
        isEmpty,
      );
    });

    test('6. No overlapping recurring days returns no match', () {
      final ride = buildRide(days: ['monday', 'wednesday', 'friday']);
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60,
        preferredEndMinutes: 8 * 60 + 20,
        rideType: RideType.car,
        travelDays: ['tuesday', 'thursday'],
      );

      expect(
        RideMatchingEngine.findExactMatches(
          query: query,
          candidateRides: [ride],
        ),
        isEmpty,
      );
    });

    test(
      '7. Ride outside time window appears ONLY as Make My Match alternative',
      () {
        final ride = buildRide(
          id: 2,
          driverName: 'Arjun',
          days: ['monday', 'tuesday'],
          stops: [
            ('Medchal', 7 * 60 + 55),
            ('Kompally', 8 * 60 + 15),
            ('Alwal Cross', 8 * 60 + 25),
            ('Demo College', 8 * 60 + 48),
          ],
        );
        final query = RideSearchQuery(
          campusId: 1,
          filterByCampus: true,
          pickupStop: 'Kompally',
          dropStop: 'Demo College',
          preferredStartMinutes: 8 * 60,
          preferredEndMinutes: 8 * 60 + 10,
          rideType: RideType.car,
          travelDays: ['tuesday'],
          alternativeWindowMinutes: 15,
        );

        final exact = RideMatchingEngine.findExactMatches(
          query: query,
          candidateRides: [ride],
        );
        expect(exact, isEmpty);

        final alts = RideMatchingEngine.findAlternatives(
          query: query,
          candidateRides: [ride],
          nearbyStopPairs: const [],
        );
        expect(alts, hasLength(1));
        expect(alts.first.kind, MatchKind.alternative);
        expect(alts.first.minutesDelta, 5);
        expect(
          alts.first.adjustmentNotes.first,
          contains('8:15 AM'),
        );
      },
    );

    test('8. Nearby sample stop alternative works transparently', () {
      final ride = buildRide(
        id: 2,
        driverName: 'Arjun',
        days: ['tuesday'],
        stops: [
          ('Kompally', 8 * 60 + 15),
          ('Alwal Cross', 8 * 60 + 25),
          ('Demo College', 8 * 60 + 48),
        ],
      );
      final pair = NearbyStopPair(
        campusId: 1,
        stopName: 'Suchitra',
        nearbyStopName: 'Alwal Cross',
        note: 'Nearby sample stop',
        isDemo: true,
      );
      final query = RideSearchQuery(
        campusId: 1,
        filterByCampus: true,
        pickupStop: 'Suchitra',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60 + 15,
        preferredEndMinutes: 8 * 60 + 30,
        rideType: RideType.car,
        travelDays: ['tuesday'],
      );

      final exact = RideMatchingEngine.findExactMatches(
        query: query,
        candidateRides: [ride],
      );
      expect(exact, isEmpty);

      final alts = RideMatchingEngine.findAlternatives(
        query: query,
        candidateRides: [ride],
        nearbyStopPairs: [pair],
      );
      expect(alts, hasLength(1));
      expect(alts.first.usesNearbyStop, isTrue);
      expect(alts.first.pickupStop, 'Alwal Cross');
      expect(
        alts.first.adjustmentNotes.first,
        contains('sample data'),
      );
    });
  });

  group('RideMatchingEngine — Streaks, Points & Badges', () {
    test('Pending / declined / one-sided completion do not count', () {
      final summary = RideMatchingEngine.computeStreakAndRewards(
        profileId: 10,
        profileRequests: [
          buildRequest(
            id: 1,
            tripDate: '2026-12-19',
            status: RideRequestStatus.pending,
            driverDone: false,
            riderDone: false,
            pointsAwarded: false,
          ),
          buildRequest(
            id: 2,
            tripDate: '2026-12-19',
            status: RideRequestStatus.confirmed,
            driverDone: true,
            riderDone: false,
            pointsAwarded: false,
          ),
        ],
        ledgerEntries: const [],
        referenceDateIso: '2026-12-19',
      );

      expect(summary.completedRideCount, 0);
      expect(summary.currentStreak, 0);
      expect(summary.longestStreak, 0);
      expect(summary.totalPoints, 0);
      expect(summary.badges.every((b) => !b.unlocked), isTrue);
    });

    test('Two completed rides on the same day count as ONE streak day', () {
      final summary = RideMatchingEngine.computeStreakAndRewards(
        profileId: 10,
        profileRequests: [
          buildRequest(id: 1, tripDate: '2026-12-19'),
          buildRequest(id: 2, tripDate: '2026-12-19'),
        ],
        ledgerEntries: [
          buildLedger(id: 1, rideRequestId: 1, tripDate: '2026-12-19'),
          buildLedger(id: 2, rideRequestId: 2, tripDate: '2026-12-19'),
        ],
        referenceDateIso: '2026-12-19',
      );

      expect(summary.completedRideCount, 2);
      expect(summary.currentStreak, 1);
      expect(summary.longestStreak, 1);
      expect(summary.totalPoints, 20);
      expect(
        summary.badges.firstWhere((b) => b.badgeId == 'first_shared_ride').unlocked,
        isTrue,
      );
      expect(
        summary.badges.firstWhere((b) => b.badgeId == 'streak_3_day').unlocked,
        isFalse,
      );
    });

    test('3-Day and 5-Day Streak badges unlock strictly when conditions met', () {
      final summary3 = RideMatchingEngine.computeStreakAndRewards(
        profileId: 10,
        profileRequests: [
          buildRequest(id: 1, tripDate: '2026-12-17'),
          buildRequest(id: 2, tripDate: '2026-12-18'),
          buildRequest(id: 3, tripDate: '2026-12-19'),
        ],
        ledgerEntries: [
          buildLedger(id: 1, rideRequestId: 1, tripDate: '2026-12-17'),
          buildLedger(id: 2, rideRequestId: 2, tripDate: '2026-12-18'),
          buildLedger(id: 3, rideRequestId: 3, tripDate: '2026-12-19'),
        ],
        referenceDateIso: '2026-12-19',
      );

      expect(summary3.currentStreak, 3);
      expect(summary3.longestStreak, 3);
      expect(
        summary3.badges.firstWhere((b) => b.badgeId == 'streak_3_day').unlocked,
        isTrue,
      );
      expect(
        summary3.badges.firstWhere((b) => b.badgeId == 'streak_5_day').unlocked,
        isFalse,
      );
      expect(summary3.nextBadgeTitle, '5-Day Streak');

      final summary5 = RideMatchingEngine.computeStreakAndRewards(
        profileId: 10,
        profileRequests: [
          buildRequest(id: 1, tripDate: '2026-12-15'),
          buildRequest(id: 2, tripDate: '2026-12-16'),
          buildRequest(id: 3, tripDate: '2026-12-17'),
          buildRequest(id: 4, tripDate: '2026-12-18'),
          buildRequest(id: 5, tripDate: '2026-12-19'),
        ],
        ledgerEntries: [
          for (var i = 1; i <= 5; i++)
            buildLedger(
              id: i,
              rideRequestId: i,
              tripDate: '2026-12-${14 + i}',
            ),
        ],
        referenceDateIso: '2026-12-19',
      );

      expect(summary5.currentStreak, 5);
      expect(summary5.longestStreak, 5);
      expect(
        summary5.badges.every((b) => b.unlocked),
        isTrue,
      );
      expect(summary5.nextBadgeTitle, isNull);
    });

    test('Skipped day breaks current streak while preserving longest streak', () {
      final summary = RideMatchingEngine.computeStreakAndRewards(
        profileId: 10,
        profileRequests: [
          buildRequest(id: 1, tripDate: '2026-12-10'),
          buildRequest(id: 2, tripDate: '2026-12-11'),
          buildRequest(id: 3, tripDate: '2026-12-12'),
        ],
        ledgerEntries: const [],
        referenceDateIso: '2026-12-19',
      );

      expect(summary.currentStreak, 0);
      expect(summary.longestStreak, 3);
      expect(summary.mostRecentCompletedDate, '2026-12-12');
    });
  });
}
