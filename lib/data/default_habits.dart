import '../models/habit.dart';

class DefaultHabits {
  /// All default habits — the `name` field stores a localization key
  /// which is resolved at display time via `t(context, key)`.
  static List<Habit> get all => [
        // 🧎 Prayer
        Habit(name: 'habit_fajr', category: 'cat_prayer', displayOrder: 1),
        Habit(name: 'habit_dhuhr', category: 'cat_prayer', displayOrder: 2),
        Habit(name: 'habit_asr', category: 'cat_prayer', displayOrder: 3),
        Habit(name: 'habit_maghrib', category: 'cat_prayer', displayOrder: 4),
        Habit(name: 'habit_isha', category: 'cat_prayer', displayOrder: 5),
        Habit(name: 'habit_tahajjud', category: 'cat_prayer', displayOrder: 6),

        // 📖 Quran & Knowledge
        Habit(
            name: 'habit_quran_meaning',
            category: 'cat_quran',
            displayOrder: 8),
        Habit(
            name: 'habit_half_page_quran',
            category: 'cat_quran',
            displayOrder: 9),
        Habit(name: 'habit_adhkar', category: 'cat_quran', displayOrder: 10),
        Habit(
            name: 'habit_10_seerah', category: 'cat_quran', displayOrder: 11),
        Habit(
            name: 'habit_20_seerah', category: 'cat_quran', displayOrder: 12),
        Habit(
            name: 'habit_khatam_quran',
            category: 'cat_quran',
            displayOrder: 13),

        // ❤️ Character
        Habit(
            name: 'habit_no_backbiting',
            category: 'cat_character',
            displayOrder: 14),
        Habit(
            name: 'habit_good_parents',
            category: 'cat_character',
            displayOrder: 15),

        // 🤲 Charity
        Habit(
            name: 'habit_charity', category: 'cat_charity', displayOrder: 16),
        Habit(
            name: 'habit_5_taka', category: 'cat_charity', displayOrder: 17),

        // 🌙 Discipline
        Habit(
            name: 'habit_sleep', category: 'cat_discipline', displayOrder: 18),
        Habit(
            name: 'habit_reduce_internet',
            category: 'cat_discipline',
            displayOrder: 19),
        Habit(
            name: 'habit_no_internet',
            category: 'cat_discipline',
            displayOrder: 20),
        Habit(
            name: 'habit_no_music',
            category: 'cat_discipline',
            displayOrder: 21),
        Habit(
            name: 'habit_5min_dua',
            category: 'cat_discipline',
            displayOrder: 22),
      ];

  /// Ramadan-specific extra habits
  static List<Habit> get ramadanHabits => [
        Habit(
            name: 'habit_suhoor', category: 'cat_ramadan', displayOrder: 100),
        Habit(
            name: 'habit_iftar_dua',
            category: 'cat_ramadan',
            displayOrder: 101),
        Habit(
            name: 'habit_tarawih', category: 'cat_ramadan', displayOrder: 102),
        Habit(
            name: 'habit_itikaf', category: 'cat_ramadan', displayOrder: 103),
        Habit(
            name: 'habit_extra_quran',
            category: 'cat_ramadan',
            displayOrder: 104),
        Habit(
            name: 'habit_qiyam', category: 'cat_ramadan', displayOrder: 105),
      ];

  static String getCategoryEmoji(String category) {
    switch (category) {
      case 'cat_prayer':
        return '🧎';
      case 'cat_quran':
        return '📖';
      case 'cat_character':
        return '❤️';
      case 'cat_charity':
        return '🤲';
      case 'cat_discipline':
        return '🌙';
      case 'cat_ramadan':
        return '🌕';
      default:
        return '📌';
    }
  }
}
