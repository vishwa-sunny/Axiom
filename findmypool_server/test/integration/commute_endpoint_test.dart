import 'package:findmypool_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Commute IQ endpoint', (sessionBuilder, endpoints) {
    setUp(() async {
      await endpoints.commute.ensureDemoSeeded(sessionBuilder);
    });

    test('Demo seeding is idempotent and creates no duplicates', () async {
      await endpoints.commute.ensureDemoSeeded(sessionBuilder);
      final campuses = await endpoints.commute.getCampuses(sessionBuilder);
      final profiles = await endpoints.commute.getDemoProfiles(sessionBuilder);
      expect(campuses.length, 2);
      expect(profiles.length, 6);
    });

    test(
      'Full request -> accept -> per-day seat decrement -> dual completion -> idempotent points flow',
      () async {
        final profiles = await endpoints.commute.getDemoProfiles(
          sessionBuilder,
        );
        final campuses = await endpoints.commute.getCampuses(sessionBuilder);
        final demoCollege = campuses.firstWhere((c) => c.code == 'demo-college');
        final ananya = profiles.firstWhere((p) => p.demoKey == 'rider-ananya');
        final meghana = profiles.firstWhere(
          (p) => p.demoKey == 'driver-meghana',
        );

        final ananyaRewardsBefore = await endpoints.commute.getStreakAndRewards(
          sessionBuilder,
          ananya.id!,
        );
        final meghanaRewardsBefore = await endpoints.commute
            .getStreakAndRewards(sessionBuilder, meghana.id!);

        // Search exact / partial-route match for Kompally -> Demo College
        final search = await endpoints.commute.findRides(
          sessionBuilder,
          RideSearchQuery(
            campusId: demoCollege.id!,
            filterByCampus: true,
            pickupStop: 'Kompally',
            dropStop: 'Demo College',
            preferredStartMinutes: 8 * 60,
            preferredEndMinutes: 8 * 60 + 20,
            rideType: RideType.car,
            travelDays: ['monday', 'wednesday'],
          ),
        );
        expect(search.hasExactMatches, isTrue);
        final meghanaMatch = search.exactMatches.firstWhere(
          (m) => m.ride.ride.driverProfileId == meghana.id,
        );
        final seatsBeforeMon = meghanaMatch.availableSeatsByDay['monday']!;
        final seatsBeforeWed = meghanaMatch.availableSeatsByDay['wednesday']!;

        // Rider creates request for Monday
        final req = await endpoints.commute.createRideRequest(
          sessionBuilder,
          rideId: meghanaMatch.ride.ride.id!,
          riderProfileId: ananya.id!,
          pickupStop: 'Kompally',
          dropStop: 'Demo College',
          travelDay: 'monday',
          isAlternative: false,
        );
        expect(req.status, RideRequestStatus.pending);

        // Pending ride must NOT earn points or complete
        await expectLater(
          endpoints.commute.markRideCompleted(
            sessionBuilder,
            requestId: req.id!,
            profileId: ananya.id!,
          ),
          throwsA(isA<CommuteException>()),
        );

        // Driver accepts Monday request
        final accepted = await endpoints.commute.respondToRideRequest(
          sessionBuilder,
          requestId: req.id!,
          driverProfileId: meghana.id!,
          accept: true,
        );
        expect(accepted.status, RideRequestStatus.confirmed);

        // Verify seat count decremented ONLY on Monday, NOT Wednesday
        final driverRides = await endpoints.commute.getRidesForDriver(
          sessionBuilder,
          meghana.id!,
        );
        final updatedRide = driverRides.firstWhere(
          (r) => r.ride.id == meghanaMatch.ride.ride.id,
        );
        expect(updatedRide.availableSeatsByDay['monday'], seatsBeforeMon - 1);
        expect(updatedRide.availableSeatsByDay['wednesday'], seatsBeforeWed);

        // One-sided completion must NOT award points
        final oneSided = await endpoints.commute.markRideCompleted(
          sessionBuilder,
          requestId: accepted.id!,
          profileId: ananya.id!,
        );
        expect(oneSided.riderMarkedComplete, isTrue);
        expect(oneSided.driverMarkedComplete, isFalse);
        expect(oneSided.status, RideRequestStatus.confirmed);
        expect(oneSided.pointsAwarded, isFalse);

        final midAnanya = await endpoints.commute.getStreakAndRewards(
          sessionBuilder,
          ananya.id!,
        );
        expect(midAnanya.totalPoints, ananyaRewardsBefore.totalPoints);

        // Second participant confirms -> completed + 10 points awarded ONCE to each
        final completed = await endpoints.commute.markRideCompleted(
          sessionBuilder,
          requestId: accepted.id!,
          profileId: meghana.id!,
        );
        expect(completed.status, RideRequestStatus.completed);
        expect(completed.pointsAwarded, isTrue);

        // Repeated completion taps must NOT award duplicate points
        await endpoints.commute.markRideCompleted(
          sessionBuilder,
          requestId: accepted.id!,
          profileId: ananya.id!,
        );
        await endpoints.commute.markRideCompleted(
          sessionBuilder,
          requestId: accepted.id!,
          profileId: meghana.id!,
        );

        final finalAnanya = await endpoints.commute.getStreakAndRewards(
          sessionBuilder,
          ananya.id!,
        );
        final finalMeghana = await endpoints.commute.getStreakAndRewards(
          sessionBuilder,
          meghana.id!,
        );
        expect(finalAnanya.totalPoints, ananyaRewardsBefore.totalPoints + 10);
        expect(
          finalMeghana.totalPoints,
          meghanaRewardsBefore.totalPoints + 10,
        );
      },
    );

    test('Save unmatched request updates aggregate area demand', () async {
      final profiles = await endpoints.commute.getDemoProfiles(sessionBuilder);
      final campuses = await endpoints.commute.getCampuses(sessionBuilder);
      final demoCollege = campuses.firstWhere((c) => c.code == 'demo-college');
      final ananya = profiles.firstWhere((p) => p.demoKey == 'rider-ananya');

      final demandBefore = await endpoints.commute.getAreaDemandSummary(
        sessionBuilder,
        demoCollege.id!,
      );
      final kompallyWedBefore = demandBefore
          .where((d) => d.pickupArea == 'Kompally' && d.travelDay == 'wednesday')
          .fold<int>(0, (sum, d) => sum + d.requestCount);

      final saved = await endpoints.commute.saveUnmatchedRequest(
        sessionBuilder,
        riderProfileId: ananya.id!,
        campusId: demoCollege.id!,
        pickupArea: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 19 * 60,
        preferredEndMinutes: 19 * 60 + 20,
        rideType: RideType.car,
        travelDays: ['wednesday'],
      );
      expect(saved.id, isNotNull);

      final demandAfter = await endpoints.commute.getAreaDemandSummary(
        sessionBuilder,
        demoCollege.id!,
      );
      final kompallyWedAfter = demandAfter
          .where((d) => d.pickupArea == 'Kompally' && d.travelDay == 'wednesday')
          .fold<int>(0, (sum, d) => sum + d.requestCount);
      expect(kompallyWedAfter, kompallyWedBefore + 1);
    });

    test('Weekly planner returns live statuses from backend data', () async {
      final profiles = await endpoints.commute.getDemoProfiles(sessionBuilder);
      final campuses = await endpoints.commute.getCampuses(sessionBuilder);
      final demoCollege = campuses.firstWhere((c) => c.code == 'demo-college');
      final kavya = profiles.firstWhere((p) => p.demoKey == 'rider-kavya');

      final planner = await endpoints.commute.getWeeklyPlanner(
        sessionBuilder,
        riderProfileId: kavya.id!,
        campusId: demoCollege.id!,
        pickupStop: 'Kompally',
        dropStop: 'Demo College',
        preferredStartMinutes: 8 * 60,
        preferredEndMinutes: 8 * 60 + 20,
        rideType: RideType.car,
        selectedDays: ['monday', 'tuesday', 'wednesday', 'thursday', 'friday'],
      );

      final byDay = {for (final e in planner) e.day: e};
      expect(byDay['thursday']!.status, PlannerDayStatus.confirmed);
      expect(byDay['friday']!.status, PlannerDayStatus.pending);
      expect(byDay['monday']!.status, PlannerDayStatus.available);
      expect(byDay['saturday']!.status, PlannerDayStatus.unselected);
    });
  });
}
