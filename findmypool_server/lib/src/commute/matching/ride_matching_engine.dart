import '../../generated/protocol.dart';
import '../commute_time.dart';

/// Pure, deterministic ride-matching, Make My Match, and streak/reward engine.
///
/// Owner: Rithika (matching rules, Make My Match logic, test scenarios).
///
/// Design principles:
/// - Transparent deterministic rules — NEVER represented as AI/ML.
/// - No arbitrary match percentages.
/// - Every explanation and adjustment note is derived directly from actual rules.
/// - Exact matches and alternatives are strictly separated.
class RideMatchingEngine {
  RideMatchingEngine._();

  static const int pointsPerCompletedRide = 10;
  static const int defaultAlternativeWindowMinutes = 15;
  static const String rewardsDisclaimer =
      'Demo rewards — no cash value. Awarded only after both driver and rider confirm completion.';

  /// Returns the ordered matching stop indices if [pickupStop] and [dropStop]
  /// both appear on [stops] with drop strictly after pickup.
  static ({int pickupIndex, int dropIndex, RideStop pickup, RideStop drop})?
  findOrderedStops(
    List<RideStop> stops,
    String pickupStop,
    String dropStop,
  ) {
    final sorted = [...stops]..sort((a, b) => a.stopOrder.compareTo(b.stopOrder));
    final normPickup = pickupStop.trim().toLowerCase();
    final normDrop = dropStop.trim().toLowerCase();

    if (normPickup.isEmpty || normDrop.isEmpty || normPickup == normDrop) {
      return null;
    }

    var pickupIndex = -1;
    var dropIndex = -1;
    for (var i = 0; i < sorted.length; i++) {
      final name = sorted[i].stopName.trim().toLowerCase();
      if (pickupIndex == -1 && name == normPickup) {
        pickupIndex = i;
      } else if (pickupIndex != -1 && name == normDrop) {
        dropIndex = i;
        break;
      }
    }

    if (pickupIndex == -1 || dropIndex == -1 || dropIndex <= pickupIndex) {
      return null;
    }

    return (
      pickupIndex: pickupIndex,
      dropIndex: dropIndex,
      pickup: sorted[pickupIndex],
      drop: sorted[dropIndex],
    );
  }

  /// Evaluates exact matches against all 7 required criteria:
  /// 1. Campus matches (when `query.filterByCampus` is true)
  /// 2. Ride type matches
  /// 3. Pickup stop appears on driver's route
  /// 4. Drop stop appears strictly after pickup stop
  /// 5. Pickup time at rider's stop falls inside preferred time window
  /// 6. At least one requested day overlaps driver's recurring days
  /// 7. At least one overlapping day has an available seat (`> 0`)
  static List<MatchResult> findExactMatches({
    required RideSearchQuery query,
    required List<RideWithStops> candidateRides,
  }) {
    final requestedDays = CommuteTime.normalizeDays(query.travelDays);
    if (requestedDays.isEmpty) return [];

    final start = query.preferredStartMinutes;
    final end = query.preferredEndMinutes;
    if (start > end) return [];

    final results = <MatchResult>[];

    for (final rideWithStops in candidateRides) {
      final ride = rideWithStops.ride;
      if (!ride.isActive) continue;

      if (query.filterByCampus && ride.campusId != query.campusId) {
        continue;
      }

      if (ride.rideType != query.rideType) {
        continue;
      }

      final stopMatch = findOrderedStops(
        rideWithStops.stops,
        query.pickupStop,
        query.dropStop,
      );
      if (stopMatch == null) continue;

      final pickupMinutes = stopMatch.pickup.pickupMinutes;
      if (pickupMinutes < start || pickupMinutes > end) {
        continue;
      }

      final rideDays = CommuteTime.normalizeDays(ride.recurringDays);
      final overlappingDays = requestedDays
          .where((d) => rideDays.contains(d))
          .toList();
      if (overlappingDays.isEmpty) continue;

      final availableDays = <String>[];
      final seatsByDay = <String, int>{};
      for (final day in overlappingDays) {
        final remaining = rideWithStops.availableSeatsByDay[day] ?? 0;
        if (remaining > 0) {
          availableDays.add(day);
          seatsByDay[day] = remaining;
        }
      }
      if (availableDays.isEmpty) continue;

      final unmatchedDays = requestedDays
          .where((d) => !availableDays.contains(d))
          .toList();

      final isPartialRoute =
          stopMatch.pickupIndex > 0 ||
          stopMatch.dropIndex < rideWithStops.stops.length - 1;

      final explanations = <String>[
        isPartialRoute
            ? 'Your pickup (${stopMatch.pickup.stopName}) and drop (${stopMatch.drop.stopName}) appear in order along this route (partial-route match).'
            : 'Your pickup (${stopMatch.pickup.stopName}) and drop (${stopMatch.drop.stopName}) match this full route in order.',
        'Illustrative pickup at ${stopMatch.pickup.stopName} is ${CommuteTime.formatMinutes(pickupMinutes)}, within your ${CommuteTime.formatMinutes(start)}–${CommuteTime.formatMinutes(end)} window.',
        '${ride.rideType == RideType.car ? 'Car' : 'Bike'} ride type matches your selection.',
        'Available on ${CommuteTime.joinDays(availableDays)}.',
        _formatSeatSummary(seatsByDay, availableDays),
      ];

      if (unmatchedDays.isNotEmpty) {
        explanations.add(
          'Not available on ${CommuteTime.joinDays(unmatchedDays)}.',
        );
      }

      results.add(
        MatchResult(
          kind: MatchKind.exact,
          ride: rideWithStops,
          pickupStop: stopMatch.pickup.stopName,
          dropStop: stopMatch.drop.stopName,
          pickupMinutes: pickupMinutes,
          matchingDays: availableDays,
          unmatchedDays: unmatchedDays,
          availableSeatsByDay: seatsByDay,
          explanations: explanations,
          adjustmentNotes: const [],
          usesNearbyStop: false,
          requestedOriginalPickup: query.pickupStop,
          minutesDelta: 0,
        ),
      );
    }

    // Sort deterministically: most matching days first, then closest pickup time to window midpoint.
    final midpoint = (start + end) ~/ 2;
    results.sort((a, b) {
      final dayCmp = b.matchingDays.length.compareTo(a.matchingDays.length);
      if (dayCmp != 0) return dayCmp;
      final aDist = (a.pickupMinutes - midpoint).abs();
      final bDist = (b.pickupMinutes - midpoint).abs();
      if (aDist != bDist) return aDist.compareTo(bDist);
      return a.ride.ride.driverName.compareTo(b.ride.ride.driverName);
    });

    return results;
  }

  /// Evaluates "Make My Match" alternatives when no exact match satisfies
  /// the rider's preferences.
  ///
  /// Explores:
  /// A. Rides up to [query.alternativeWindowMinutes] earlier or later than the
  ///    preferred pickup-time window.
  /// B. Rides passing through a predefined nearby sample stop (if present in
  ///    [nearbyStopPairs]) before the requested drop stop, within the preferred
  ///    or flexible time window.
  static List<MatchResult> findAlternatives({
    required RideSearchQuery query,
    required List<RideWithStops> candidateRides,
    required List<NearbyStopPair> nearbyStopPairs,
    List<MatchResult> exactMatches = const [],
  }) {
    final requestedDays = CommuteTime.normalizeDays(query.travelDays);
    if (requestedDays.isEmpty) return [];

    final start = query.preferredStartMinutes;
    final end = query.preferredEndMinutes;
    if (start > end) return [];

    final flexMinutes = query.alternativeWindowMinutes > 0
        ? query.alternativeWindowMinutes
        : defaultAlternativeWindowMinutes;

    final exactRideIds = exactMatches
        .map((m) => '${m.ride.ride.id}:${m.pickupStop.toLowerCase()}')
        .toSet();

    // Map nearby sample stops for the requested pickup (bidirectional lookup within campus).
    final normOrigPickup = query.pickupStop.trim().toLowerCase();
    final nearbyOptions = <String, NearbyStopPair>{};
    for (final pair in nearbyStopPairs) {
      if (query.filterByCampus && pair.campusId != query.campusId) continue;
      if (pair.stopName.trim().toLowerCase() == normOrigPickup) {
        nearbyOptions[pair.nearbyStopName.trim().toLowerCase()] = pair;
      } else if (pair.nearbyStopName.trim().toLowerCase() == normOrigPickup) {
        nearbyOptions[pair.stopName.trim().toLowerCase()] = pair;
      }
    }

    final alternatives = <MatchResult>[];
    final seenKeys = <String>{};

    for (final rideWithStops in candidateRides) {
      final ride = rideWithStops.ride;
      if (!ride.isActive) continue;
      if (query.filterByCampus && ride.campusId != query.campusId) continue;
      if (ride.rideType != query.rideType) continue;

      final rideDays = CommuteTime.normalizeDays(ride.recurringDays);
      final overlappingDays = requestedDays
          .where((d) => rideDays.contains(d))
          .toList();
      if (overlappingDays.isEmpty) continue;

      final availableDays = <String>[];
      final seatsByDay = <String, int>{};
      for (final day in overlappingDays) {
        final remaining = rideWithStops.availableSeatsByDay[day] ?? 0;
        if (remaining > 0) {
          availableDays.add(day);
          seatsByDay[day] = remaining;
        }
      }
      if (availableDays.isEmpty) continue;

      final unmatchedDays = requestedDays
          .where((d) => !availableDays.contains(d))
          .toList();

      // (A) Same pickup stop, outside preferred time window by 1..flexMinutes.
      final directStop = findOrderedStops(
        rideWithStops.stops,
        query.pickupStop,
        query.dropStop,
      );
      if (directStop != null) {
        final exactKey =
            '${ride.id}:${directStop.pickup.stopName.toLowerCase()}';
        final pickupMinutes = directStop.pickup.pickupMinutes;
        final delta = _minutesOutsideWindow(pickupMinutes, start, end);
        if (!exactRideIds.contains(exactKey) &&
            delta != 0 &&
            delta.abs() <= flexMinutes) {
          final dedupeKey =
              '${ride.id}:${directStop.pickup.stopName.toLowerCase()}:time';
          if (seenKeys.add(dedupeKey)) {
            final adjustment = delta > 0
                ? 'Your preferred window ends at ${CommuteTime.formatMinutes(end)}. A compatible ride is available at ${CommuteTime.formatMinutes(pickupMinutes)} ($delta min later).'
                : 'Your preferred window starts at ${CommuteTime.formatMinutes(start)}. A compatible ride is available at ${CommuteTime.formatMinutes(pickupMinutes)} (${delta.abs()} min earlier).';

            alternatives.add(
              MatchResult(
                kind: MatchKind.alternative,
                ride: rideWithStops,
                pickupStop: directStop.pickup.stopName,
                dropStop: directStop.drop.stopName,
                pickupMinutes: pickupMinutes,
                matchingDays: availableDays,
                unmatchedDays: unmatchedDays,
                availableSeatsByDay: seatsByDay,
                explanations: [
                  'Route passes ${directStop.pickup.stopName} → ${directStop.drop.stopName} in order.',
                  '${ride.rideType == RideType.car ? 'Car' : 'Bike'} ride type matches your selection.',
                  'Available on ${CommuteTime.joinDays(availableDays)}.',
                  _formatSeatSummary(seatsByDay, availableDays),
                ],
                adjustmentNotes: [adjustment],
                usesNearbyStop: false,
                requestedOriginalPickup: query.pickupStop,
                minutesDelta: delta,
              ),
            );
          }
        }
      }

      // (B) Predefined nearby sample stop within preferred or flexible time window.
      for (final entry in nearbyOptions.entries) {
        final pair = entry.value;
        final candidatePickup =
            pair.stopName.trim().toLowerCase() == normOrigPickup
            ? pair.nearbyStopName
            : pair.stopName;

        final nearbyStop = findOrderedStops(
          rideWithStops.stops,
          candidatePickup,
          query.dropStop,
        );
        if (nearbyStop == null) continue;

        final pickupMinutes = nearbyStop.pickup.pickupMinutes;
        final delta = _minutesOutsideWindow(pickupMinutes, start, end);
        if (delta.abs() > flexMinutes) continue;

        final dedupeKey =
            '${ride.id}:${nearbyStop.pickup.stopName.toLowerCase()}:nearby';
        if (!seenKeys.add(dedupeKey)) continue;

        final adjustments = <String>[
          'Uses a nearby sample stop: board at ${nearbyStop.pickup.stopName} instead of ${query.pickupStop} (sample data — no walking time assumed).',
        ];
        if (delta > 0) {
          adjustments.add(
            'Pickup is $delta min later than your preferred window (${CommuteTime.formatMinutes(end)} → ${CommuteTime.formatMinutes(pickupMinutes)}).',
          );
        } else if (delta < 0) {
          adjustments.add(
            'Pickup is ${delta.abs()} min earlier than your preferred window (${CommuteTime.formatMinutes(start)} → ${CommuteTime.formatMinutes(pickupMinutes)}).',
          );
        }

        final explanations = <String>[
          'Passes through nearby sample stop ${nearbyStop.pickup.stopName} before ${nearbyStop.drop.stopName}.',
          delta == 0
              ? 'Illustrative pickup (${CommuteTime.formatMinutes(pickupMinutes)}) is within your preferred time window.'
              : 'Illustrative pickup is ${CommuteTime.formatMinutes(pickupMinutes)} (within ±$flexMinutes min flexibility).',
          '${ride.rideType == RideType.car ? 'Car' : 'Bike'} ride type matches your selection.',
          'Available on ${CommuteTime.joinDays(availableDays)}.',
          _formatSeatSummary(seatsByDay, availableDays),
        ];

        alternatives.add(
          MatchResult(
            kind: MatchKind.alternative,
            ride: rideWithStops,
            pickupStop: nearbyStop.pickup.stopName,
            dropStop: nearbyStop.drop.stopName,
            pickupMinutes: pickupMinutes,
            matchingDays: availableDays,
            unmatchedDays: unmatchedDays,
            availableSeatsByDay: seatsByDay,
            explanations: explanations,
            adjustmentNotes: adjustments,
            usesNearbyStop: true,
            requestedOriginalPickup: query.pickupStop,
            minutesDelta: delta,
          ),
        );
      }
    }

    // Sort: direct time alternatives first, then smallest time delta, then most matching days.
    alternatives.sort((a, b) {
      if (a.usesNearbyStop != b.usesNearbyStop) {
        return a.usesNearbyStop ? 1 : -1;
      }
      final deltaCmp = a.minutesDelta.abs().compareTo(b.minutesDelta.abs());
      if (deltaCmp != 0) return deltaCmp;
      final dayCmp = b.matchingDays.length.compareTo(a.matchingDays.length);
      if (dayCmp != 0) return dayCmp;
      return a.ride.ride.driverName.compareTo(b.ride.ride.driverName);
    });

    return alternatives;
  }

  /// Computes deterministic streak, points, and badge progress from persisted
  /// completed rides and reward ledger rows.
  ///
  /// Rules:
  /// - Only requests where `status == RideRequestStatus.completed` AND
  ///   both `driverMarkedComplete` and `riderMarkedComplete` are true count.
  /// - Multiple completed rides on the same calendar date (`tripDate` in IST)
  ///   count as **one** streak day.
  /// - `currentStreak` counts consecutive days ending on `referenceDate` or
  ///   `referenceDate - 1 day`; any skipped day breaks the current streak to 0.
  /// - Points come strictly from persisted `RewardLedgerEntry` rows.
  static StreakRewardSummary computeStreakAndRewards({
    required int profileId,
    required List<RideRequest> profileRequests,
    required List<RewardLedgerEntry> ledgerEntries,
    String? referenceDateIso,
  }) {
    final completedRides = profileRequests
        .where(
          (r) =>
              r.status == RideRequestStatus.completed &&
              r.driverMarkedComplete &&
              r.riderMarkedComplete,
        )
        .toList();

    // Unique calendar dates (YYYY-MM-DD in Asia/Kolkata IST).
    final uniqueDateStrings =
        completedRides
            .map((r) => r.tripDate.trim())
            .where((d) => CommuteTime.parseIsoDate(d) != null)
            .toSet()
            .toList()
          ..sort();

    final parsedDates = uniqueDateStrings
        .map((d) => CommuteTime.parseIsoDate(d)!)
        .toList();

    final longestStreak = _computeLongestStreak(parsedDates);
    final refIso = referenceDateIso ?? CommuteTime.todayIstDateString();
    final refDate = CommuteTime.parseIsoDate(refIso)!;
    final currentStreak = _computeCurrentStreak(parsedDates, refDate);

    final mostRecent = uniqueDateStrings.isEmpty
        ? null
        : uniqueDateStrings.last;

    final totalPoints = ledgerEntries.fold<int>(
      0,
      (sum, entry) => sum + entry.points,
    );

    final completedCount = completedRides.length;

    final badges = <RewardBadgeStatus>[
      RewardBadgeStatus(
        badgeId: 'first_shared_ride',
        title: 'First Shared Ride',
        description: 'Complete 1 shared ride confirmed by both participants.',
        unlocked: completedCount >= 1,
        currentProgress: completedCount.clamp(0, 1),
        targetProgress: 1,
      ),
      RewardBadgeStatus(
        badgeId: 'streak_3_day',
        title: '3-Day Streak',
        description: 'Complete shared rides on 3 consecutive days.',
        unlocked: longestStreak >= 3,
        currentProgress: longestStreak.clamp(0, 3),
        targetProgress: 3,
      ),
      RewardBadgeStatus(
        badgeId: 'streak_5_day',
        title: '5-Day Streak',
        description: 'Complete shared rides on 5 consecutive days.',
        unlocked: longestStreak >= 5,
        currentProgress: longestStreak.clamp(0, 5),
        targetProgress: 5,
      ),
    ];

    RewardBadgeStatus? nextBadge;
    for (final badge in badges) {
      if (!badge.unlocked) {
        nextBadge = badge;
        break;
      }
    }

    final sortedLedger = [...ledgerEntries]
      ..sort((a, b) => b.awardedAt.compareTo(a.awardedAt));

    return StreakRewardSummary(
      profileId: profileId,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      completedRideCount: completedCount,
      mostRecentCompletedDate: mostRecent,
      totalPoints: totalPoints,
      nextBadgeTitle: nextBadge?.title,
      nextBadgeCurrent: nextBadge?.currentProgress ?? 0,
      nextBadgeTarget: nextBadge?.targetProgress ?? 0,
      badges: badges,
      recentLedger: sortedLedger,
      timezoneLabel: CommuteTime.timezoneLabel,
      disclaimer: rewardsDisclaimer,
    );
  }

  static int _computeLongestStreak(List<DateTime> sortedUniqueDates) {
    if (sortedUniqueDates.isEmpty) return 0;
    var best = 1;
    var run = 1;
    for (var i = 1; i < sortedUniqueDates.length; i++) {
      final diffDays = sortedUniqueDates[i]
          .difference(sortedUniqueDates[i - 1])
          .inDays;
      if (diffDays == 1) {
        run += 1;
        if (run > best) best = run;
      } else if (diffDays > 1) {
        run = 1;
      }
    }
    return best;
  }

  static int _computeCurrentStreak(
    List<DateTime> sortedUniqueDates,
    DateTime referenceDate,
  ) {
    if (sortedUniqueDates.isEmpty) return 0;
    final last = sortedUniqueDates.last;
    final gapFromRef = referenceDate.difference(last).inDays;

    // Active if the most recent completed ride was today (0) or yesterday (1).
    // A gap of 2+ days breaks the active streak. Future demo dates (negative)
    // still walk backwards from the last completed ride only if <= 0 days ahead
    // within today.
    if (gapFromRef > 1) {
      return 0;
    }

    var streak = 1;
    for (var i = sortedUniqueDates.length - 1; i > 0; i--) {
      final diff = sortedUniqueDates[i]
          .difference(sortedUniqueDates[i - 1])
          .inDays;
      if (diff == 1) {
        streak += 1;
      } else {
        break;
      }
    }
    return streak;
  }

  static int _minutesOutsideWindow(int pickupMinutes, int start, int end) {
    if (pickupMinutes < start) return pickupMinutes - start;
    if (pickupMinutes > end) return pickupMinutes - end;
    return 0;
  }

  static String _formatSeatSummary(
    Map<String, int> seatsByDay,
    List<String> days,
  ) {
    if (days.isEmpty) return 'No seats available.';
    final counts = days.map((d) => seatsByDay[d] ?? 0).toSet();
    if (counts.length == 1) {
      final c = counts.first;
      return c == 1
          ? '1 seat is available on each matching day.'
          : '$c seats are available on each matching day.';
    }
    final parts = days
        .map((d) => '${CommuteTime.shortDay(d)}: ${seatsByDay[d] ?? 0}')
        .join(', ');
    return 'Seats available ($parts).';
  }
}
