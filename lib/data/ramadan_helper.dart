/// Ramadan helper — provides date ranges and Ramadan-specific habits.
class RamadanHelper {
  /// Known Ramadan date ranges (approximate Gregorian equivalents).
  /// These are based on astronomical predictions and may vary by ±1 day.
  static final Map<int, List<DateTime>> _ramadanDates = {
    2025: [DateTime(2025, 2, 28), DateTime(2025, 3, 30)],
    2026: [DateTime(2026, 2, 17), DateTime(2026, 3, 19)],
    2027: [DateTime(2027, 2, 7), DateTime(2027, 3, 8)],
    2028: [DateTime(2028, 1, 27), DateTime(2028, 2, 25)],
    2029: [DateTime(2029, 1, 15), DateTime(2029, 2, 13)],
    2030: [DateTime(2030, 1, 5), DateTime(2030, 2, 3)],
  };

  /// Check if a given date falls within Ramadan.
  static bool isRamadanDate(DateTime date) {
    final range = _ramadanDates[date.year];
    if (range == null) return false;
    final start = range[0];
    final end = range[1];
    final dateOnly = DateTime(date.year, date.month, date.day);
    return !dateOnly.isBefore(start) && !dateOnly.isAfter(end);
  }

  /// Check if any day in the given month falls within Ramadan.
  static bool isRamadanMonth(int year, int month) {
    final range = _ramadanDates[year];
    if (range == null) return false;
    final start = range[0];
    final end = range[1];

    // Check if month overlaps with Ramadan range
    final monthStart = DateTime(year, month, 1);
    final monthEnd = DateTime(year, month + 1, 0); // last day of month

    return !monthStart.isAfter(end) && !monthEnd.isBefore(start);
  }

  /// Get Ramadan date range for a given year.
  static List<DateTime>? getRamadanDateRange(int year) {
    return _ramadanDates[year];
  }

  /// Ramadan-specific habit string keys (used with localization).
  static const List<String> ramadanHabitKeys = [
    'habit_suhoor',
    'habit_iftar_dua',
    'habit_itikaf',
    'habit_extra_quran',
    'habit_qiyam',
  ];

  /// Get the number of days into Ramadan for a given date.
  /// Returns 0 if not Ramadan.
  static int ramadanDayNumber(DateTime date) {
    final range = _ramadanDates[date.year];
    if (range == null) return 0;
    final start = range[0];
    final dateOnly = DateTime(date.year, date.month, date.day);
    if (dateOnly.isBefore(start)) return 0;
    final diff = dateOnly.difference(start).inDays + 1;
    if (diff > 30) return 0;
    return diff;
  }

  /// Check if date is in the last 10 days of Ramadan (for Itikaf).
  static bool isLast10Days(DateTime date) {
    final dayNum = ramadanDayNumber(date);
    return dayNum >= 21 && dayNum <= 30;
  }
}
