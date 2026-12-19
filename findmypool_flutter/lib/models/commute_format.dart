import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Shared UI formatting helpers for Commute IQ.
class CommuteFormat {
  CommuteFormat._();

  static const List<String> allDays = [
    'monday',
    'tuesday',
    'wednesday',
    'thursday',
    'friday',
    'saturday',
    'sunday',
  ];

  static const Map<String, String> dayLabels = {
    'monday': 'Monday',
    'tuesday': 'Tuesday',
    'wednesday': 'Wednesday',
    'thursday': 'Thursday',
    'friday': 'Friday',
    'saturday': 'Saturday',
    'sunday': 'Sunday',
  };

  static const Map<String, String> dayShortLabels = {
    'monday': 'Mon',
    'tuesday': 'Tue',
    'wednesday': 'Wed',
    'thursday': 'Thu',
    'friday': 'Fri',
    'saturday': 'Sat',
    'sunday': 'Sun',
  };

  static String displayDay(String raw) {
    final key = raw.trim().toLowerCase();
    return dayLabels[key] ?? raw;
  }

  static String shortDay(String raw) {
    final key = raw.trim().toLowerCase();
    return dayShortLabels[key] ?? raw;
  }

  static String formatMinutes(int minutesFromMidnight) {
    final clamped = minutesFromMidnight.clamp(0, 1439);
    final hour24 = clamped ~/ 60;
    final minute = clamped % 60;
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 == 0
        ? 12
        : hour24 > 12
        ? hour24 - 12
        : hour24;
    final minStr = minute.toString().padLeft(2, '0');
    return '$hour12:$minStr $period';
  }

  static int timeOfDayToMinutes(TimeOfDay time) =>
      time.hour * 60 + time.minute;

  static TimeOfDay minutesToTimeOfDay(int minutes) {
    final clamped = minutes.clamp(0, 1439);
    return TimeOfDay(hour: clamped ~/ 60, minute: clamped % 60);
  }

  static String rideTypeLabel(RideType type) =>
      type == RideType.car ? 'Car' : 'Bike';

  static IconData rideTypeIcon(RideType type) =>
      type == RideType.car ? Icons.directions_car_rounded : Icons.two_wheeler_rounded;

  static String statusLabel(RideRequestStatus status) => switch (status) {
    RideRequestStatus.pending => 'Pending',
    RideRequestStatus.confirmed => 'Confirmed',
    RideRequestStatus.declined => 'Declined',
    RideRequestStatus.completed => 'Completed',
  };

  static Color parseHexColor(String hex, [Color fallback = const Color(0xFF0D9488)]) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      if (value != null) return Color(value);
    }
    return fallback;
  }
}
