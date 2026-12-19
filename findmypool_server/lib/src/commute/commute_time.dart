/// Time and calendar helpers for Commute IQ.
///
/// Documented timezone choice:
/// Demo college schedules and streak calendar days use **Asia/Kolkata (IST, UTC+05:30)**
/// to stay consistent with the sample Hyderabad commute corridor
/// (Medchal -> Kompally -> Suchitra -> Demo College) regardless of server/browser locale.
class CommuteTime {
  CommuteTime._();

  static const String timezoneLabel = 'Asia/Kolkata (IST, UTC+05:30)';
  static const Duration istOffset = Duration(hours: 5, minutes: 30);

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

  static String normalizeDay(String raw) {
    final lower = raw.trim().toLowerCase();
    for (final day in allDays) {
      if (lower == day || lower == day.substring(0, 3)) {
        return day;
      }
    }
    return lower;
  }

  static List<String> normalizeDays(Iterable<String> rawDays) {
    final unique = <String>{};
    for (final d in rawDays) {
      final norm = normalizeDay(d);
      if (allDays.contains(norm)) {
        unique.add(norm);
      }
    }
    return allDays.where(unique.contains).toList();
  }

  static String displayDay(String raw) {
    final norm = normalizeDay(raw);
    return dayLabels[norm] ?? raw;
  }

  static String shortDay(String raw) {
    final norm = normalizeDay(raw);
    return dayShortLabels[norm] ?? raw;
  }

  static String joinDays(List<String> days) {
    if (days.isEmpty) return 'None';
    final labels = days.map(displayDay).toList();
    if (labels.length == 1) return labels.first;
    if (labels.length == 2) return '${labels[0]} and ${labels[1]}';
    return '${labels.sublist(0, labels.length - 1).join(', ')} and ${labels.last}';
  }

  /// Formats minutes since midnight (0..1439) as e.g. `8:10 AM`.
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

  /// Returns current date/time shifted into IST calendar fields (UTC container).
  static DateTime nowInIst([DateTime? utcNow]) {
    final base = (utcNow ?? DateTime.now()).toUtc();
    return base.add(istOffset);
  }

  /// Formats a DateTime's Y/M/D components as `YYYY-MM-DD`.
  static String formatIsoDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses `YYYY-MM-DD` strictly into a calendar UTC date at 00:00.
  static DateTime? parseIsoDate(String raw) {
    final parts = raw.trim().split('-');
    if (parts.length != 3) return null;
    final y = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final d = int.tryParse(parts[2]);
    if (y == null || m == null || d == null) return null;
    return DateTime.utc(y, m, d);
  }

  /// Returns today's ISO date string in IST.
  static String todayIstDateString([DateTime? utcNow]) {
    final ist = nowInIst(utcNow);
    return formatIsoDate(DateTime.utc(ist.year, ist.month, ist.day));
  }

  /// Maps a weekday name (`monday`..`sunday`) to the upcoming (or current)
  /// calendar date string in IST (`YYYY-MM-DD`).
  static String upcomingDateForDay(String dayName, [DateTime? utcNow]) {
    final norm = normalizeDay(dayName);
    final targetWeekday = allDays.indexOf(norm) + 1; // 1 = Monday .. 7 = Sunday
    final ist = nowInIst(utcNow);
    final today = DateTime.utc(ist.year, ist.month, ist.day);
    if (targetWeekday <= 0) {
      return formatIsoDate(today);
    }
    var delta = targetWeekday - today.weekday;
    if (delta < 0) delta += 7;
    return formatIsoDate(today.add(Duration(days: delta)));
  }

  /// Returns the ISO date string `daysAgo` before today in IST.
  static String daysAgoIstDateString(int daysAgo, [DateTime? utcNow]) {
    final ist = nowInIst(utcNow);
    final today = DateTime.utc(ist.year, ist.month, ist.day);
    return formatIsoDate(today.subtract(Duration(days: daysAgo)));
  }
}
