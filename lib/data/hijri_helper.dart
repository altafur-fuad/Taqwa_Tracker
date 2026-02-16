import 'package:hijri/hijri_calendar.dart';

/// Hijri calendar helper — wraps the hijri package for display.
class HijriHelper {
  /// Get Hijri date for a Gregorian date.
  static HijriCalendar fromGregorian(DateTime date) {
    return HijriCalendar.fromDate(date);
  }

  /// Format Hijri date as "DD MonthName YYYY"
  static String formatHijri(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    return '${hijri.hDay} ${hijri.getLongMonthName()} ${hijri.hYear}';
  }

  /// Get Hijri month name in Bangla
  static String getMonthNameBn(int month) {
    const months = {
      1: 'মুহাররম',
      2: 'সফর',
      3: 'রবিউল আউয়াল',
      4: 'রবিউস সানী',
      5: 'জমাদিউল আউয়াল',
      6: 'জমাদিউস সানী',
      7: 'রজব',
      8: 'শাবান',
      9: 'রমাদান',
      10: 'শাওয়াল',
      11: 'জিলকদ',
      12: 'জিলহজ',
    };
    return months[month] ?? '';
  }

  /// Format Hijri date in Bangla
  static String formatHijriBn(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    final dayBn = _toBanglaDigit(hijri.hDay);
    final monthBn = getMonthNameBn(hijri.hMonth);
    final yearBn = _toBanglaDigit(hijri.hYear);
    return '$dayBn $monthBn $yearBn';
  }

  /// Format based on language
  static String format(DateTime date, String lang) {
    if (lang == 'BN') return formatHijriBn(date);
    return formatHijri(date);
  }

  /// Check if current Hijri month is Ramadan (month 9)
  static bool isHijriRamadan(DateTime date) {
    final hijri = HijriCalendar.fromDate(date);
    return hijri.hMonth == 9;
  }

  /// Get Hijri day number in current month
  static int hijriDay(DateTime date) {
    return HijriCalendar.fromDate(date).hDay;
  }

  /// Convert int to Bangla digits
  static String _toBanglaDigit(int number) {
    const banglaDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return number.toString().split('').map((d) {
      final idx = int.tryParse(d);
      return idx != null ? banglaDigits[idx] : d;
    }).join();
  }
}
