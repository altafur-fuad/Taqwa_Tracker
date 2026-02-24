import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

/// Centralized localization helper.
/// Usage: `t(context, 'key')` returns the translated string.
String t(BuildContext context, String key) {
  final lang = Provider.of<SettingsProvider>(context, listen: false).language;
  final map = lang == 'BN' ? _bn : _en;
  return map[key] ?? _en[key] ?? key;
}

/// Same as [t] but without context — use when you have the language string directly.
String tLang(String lang, String key) {
  final map = lang == 'BN' ? _bn : _en;
  return map[key] ?? _en[key] ?? key;
}

// ─────────────────────────────────────────────
// English Strings
// ─────────────────────────────────────────────
const Map<String, String> _en = {
  // App
  'app_name': 'Taqwa Tracker',
  'app_subtitle': 'Build consistency in ibadah',

  // Nav
  'nav_board': 'Board',
  'nav_stats': 'Stats',
  'nav_settings': 'Settings',
  'nav_prayer': 'Prayer',

  // Monthly Board
  'habits': 'Habits',
  'today': 'Today',
  'done': 'Done',
  'possible': 'Possible',
  'progress': 'Progress',

  // Daily View
  'completed': 'Completed',
  'total': 'Total',
  'done_check': 'Done ✓',
  'daily_note': 'Daily Note',
  'note_hint': 'Write your reflection for the day...',

  // Statistics
  'statistics': 'Statistics',
  'monthly_completion': 'Monthly Completion',
  'of_completed': 'completed',
  'best_habit': 'Best Habit',
  'needs_work': 'Needs Work',
  'days': 'days',
  'top_habits_month': 'Top Habits This Month',
  'habit_breakdown': 'Habit Breakdown',
  'longest_streak': 'Longest streak',
  'current_streak': 'Current streak',

  // Settings
  'appearance': 'Appearance',
  'system': 'System',
  'light': 'Light',
  'dark': 'Dark',
  'reminders': 'Reminders',
  'daily_reminder': 'Daily Reminder',
  'enabled': 'Enabled',
  'disabled': 'Disabled',
  'reminder_time': 'Reminder Time',
  'language': 'Language',
  'data': 'Data',
  'export_data': 'Export Data',
  'export_desc': 'Export all habits and completions',
  'data_exported': 'Data exported',
  'records': 'records',
  'reset_all': 'Reset All Data',
  'reset_desc': 'This will delete all progress',
  'reset_title': 'Reset All Data',
  'reset_warning':
      'This will permanently delete all your progress, completions, and notes. Default habits will be restored.\n\nThis action cannot be undone.',
  'cancel': 'Cancel',
  'reset': 'Reset',
  'all_data_reset': 'All data has been reset',
  'about': 'About',
  'version': 'Version 1.0.0',
  'about_desc': 'Build consistency in ibadah\nwith clear visualization & accountability',

  // Ramadan
  'ramadan': 'Ramadan',
  'ramadan_mode': 'Ramadan Mode',
  'ramadan_mode_desc': 'Enable extra Ramadan habits',
  'ramadan_active': '🌙 Ramadan Mubarak!',
  'ramadan_subtitle': 'May this blessed month bring you closer to Allah',

  // Notifications
  'notif_title': '🕌 Taqwa Tracker',
  'notif_body': 'Reminder to update today\'s ibadah.',

  // ─── Categories ───
  'cat_prayer': 'Prayer',
  'cat_quran': 'Quran & Knowledge',
  'cat_character': 'Character',
  'cat_charity': 'Charity',
  'cat_discipline': 'Discipline',
  'cat_ramadan': 'Ramadan',

  // ─── Habit Names ───
  'habit_fajr': 'Fajr',
  'habit_dhuhr': 'Dhuhr',
  'habit_asr': 'Asr',
  'habit_maghrib': 'Maghrib',
  'habit_isha': 'Isha',
  'habit_tahajjud': 'Tahajjud',
  'habit_tarawih': 'Tarawih',
  'habit_quran_meaning': 'Quran with meaning',
  'habit_half_page_quran': 'Half page Quran',
  'habit_adhkar': 'Adhkar',
  'habit_10_seerah': '10 pages Seerah',
  'habit_20_seerah': '20 pages Seerah',
  'habit_khatam_quran': 'Khatam Quran',
  'habit_no_backbiting': 'No backbiting',
  'habit_good_parents': 'Good with parents',
  'habit_charity': 'Charity',
  'habit_5_taka': '5 taka charity',
  'habit_sleep': 'Sleep on time',
  'habit_reduce_internet': 'Reduce internet',
  'habit_no_internet': 'No unnecessary internet',
  'habit_no_music': 'No music',
  'habit_5min_dua': '5 minutes dua',

  // Ramadan habits
  'habit_suhoor': 'Suhoor',
  'habit_iftar_dua': 'Iftar Dua',
  'habit_itikaf': 'Itikaf',
  'habit_extra_quran': 'Extra Quran (1 Juz)',
  'habit_qiyam': 'Qiyam ul-Layl',

  // Prayer Times Screen
  'prayer_times': 'Prayer Times',
  'fajr': 'Fajr',
  'sunrise': 'Sunrise',
  'dhuhr': 'Dhuhr',
  'asr': 'Asr',
  'maghrib': 'Maghrib',
  'isha': 'Isha',
  'seheri': 'Seheri',
  'iftar': 'Iftar',
  'seheri_ends': 'Seheri ends at',
  'iftar_time': 'Iftar at',
  'next_prayer': 'Next Prayer',
  'hours': 'h',
  'minutes': 'm',
  'hijri_date': 'Hijri Date',
  'location': 'Location',
  'select_city': 'Select City',
  'city_updated': 'Location updated',

  // Navigation
  'nav_more': 'More',

  // Forbidden Times
  'forbidden_times': 'Forbidden Times',
  'forbidden_after_fajr': 'After Fajr → Sunrise',
  'forbidden_zenith': 'Zenith (before Dhuhr)',
  'forbidden_after_asr': 'After Asr → Maghrib',

  // GPS Location
  'detect_location': 'Detect Location',
  'detecting': 'Detecting...',
  'gps_location': 'GPS Location',

  // Daily Content
  'daily_content': 'Daily Content',
  'todays_hadith': 'Today\'s Hadith',
  'todays_ayat': 'Today\'s Ayat',

  // Dua
  'morning_evening_dua': 'Morning & Evening Dua',
  'morning_dua': 'Morning (সকাল)',
  'evening_dua': 'Evening (সন্ধ্যা)',

  // Hisnul Muslim
  'hisnul_muslim': 'Hisnul Muslim',

  // AI Chat
  'ai_chat': 'AI Assistant',
};

// ─────────────────────────────────────────────
// Bangla Strings
// ─────────────────────────────────────────────
const Map<String, String> _bn = {
  // App
  'app_name': 'তাকওয়া ট্র্যাকার',
  'app_subtitle': 'ইবাদাতে ধারাবাহিকতা গড়ুন',

  // Nav
  'nav_board': 'বোর্ড',
  'nav_stats': 'পরিসংখ্যান',
  'nav_settings': 'সেটিংস',
  'nav_prayer': 'নামায',

  // Monthly Board
  'habits': 'অভ্যাস',
  'today': 'আজ',
  'done': 'সম্পন্ন',
  'possible': 'সম্ভব',
  'progress': 'অগ্রগতি',

  // Daily View
  'completed': 'সম্পন্ন',
  'total': 'মোট',
  'done_check': 'সম্পন্ন ✓',
  'daily_note': 'দৈনিক নোট',
  'note_hint': 'আজকের দিনের প্রতিফলন লিখুন...',

  // Statistics
  'statistics': 'পরিসংখ্যান',
  'monthly_completion': 'মাসিক সম্পন্নতা',
  'of_completed': 'সম্পন্ন',
  'best_habit': 'সেরা অভ্যাস',
  'needs_work': 'উন্নতি প্রয়োজন',
  'days': 'দিন',
  'top_habits_month': 'এই মাসের সেরা অভ্যাস',
  'habit_breakdown': 'অভ্যাস বিশ্লেষণ',
  'longest_streak': 'দীর্ঘতম ধারাবাহিকতা',
  'current_streak': 'বর্তমান ধারাবাহিকতা',

  // Settings
  'appearance': 'রূপ',
  'system': 'সিস্টেম',
  'light': 'লাইট',
  'dark': 'ডার্ক',
  'reminders': 'রিমাইন্ডার',
  'daily_reminder': 'দৈনিক রিমাইন্ডার',
  'enabled': 'চালু',
  'disabled': 'বন্ধ',
  'reminder_time': 'রিমাইন্ডার সময়',
  'language': 'ভাষা',
  'data': 'ডেটা',
  'export_data': 'ডেটা রপ্তানি',
  'export_desc': 'সকল অভ্যাস ও সম্পন্নতা রপ্তানি করুন',
  'data_exported': 'ডেটা রপ্তানি হয়েছে',
  'records': 'রেকর্ড',
  'reset_all': 'সব ডেটা রিসেট',
  'reset_desc': 'এটি সব অগ্রগতি মুছে ফেলবে',
  'reset_title': 'সব ডেটা রিসেট',
  'reset_warning':
      'এটি আপনার সমস্ত অগ্রগতি, সম্পন্নতা এবং নোটগুলি স্থায়ীভাবে মুছে ফেলবে। ডিফল্ট অভ্যাসগুলি পুনরুদ্ধার করা হবে।\n\nএই কাজটি পূর্বাবস্থায় ফেরানো যাবে না।',
  'cancel': 'বাতিল',
  'reset': 'রিসেট',
  'all_data_reset': 'সব ডেটা রিসেট হয়েছে',
  'about': 'সম্পর্কে',
  'version': 'সংস্করণ ১.০.০',
  'about_desc': 'স্পষ্ট ভিজ্যুয়ালাইজেশন ও\nজবাবদিহির মাধ্যমে ইবাদাতে ধারাবাহিকতা গড়ুন',

  // Ramadan
  'ramadan': 'রমজান',
  'ramadan_mode': 'রমজান মোড',
  'ramadan_mode_desc': 'রমজানের অতিরিক্ত অভ্যাস চালু করুন',
  'ramadan_active': '🌙 রমজান মুবারক!',
  'ramadan_subtitle': 'এই বরকতময় মাস আপনাকে আল্লাহর নিকটবর্তী করুক',

  // Notifications
  'notif_title': '🕌 তাকওয়া ট্র্যাকার',
  'notif_body': 'আজকের ইবাদাত আপডেট করুন।',

  // ─── Categories ───
  'cat_prayer': 'নামায',
  'cat_quran': 'কুরআন ও জ্ঞান',
  'cat_character': 'চরিত্র',
  'cat_charity': 'দান',
  'cat_discipline': 'শৃঙ্খলা',
  'cat_ramadan': 'রমজান',

  // ─── Habit Names ───
  'habit_fajr': 'ফজর',
  'habit_dhuhr': 'যোহর',
  'habit_asr': 'আসর',
  'habit_maghrib': 'মাগরিব',
  'habit_isha': 'ইশা',
  'habit_tahajjud': 'তাহাজ্জুদ',
  'habit_tarawih': 'তারাবিহ',
  'habit_quran_meaning': 'অর্থসহ কুরআন',
  'habit_half_page_quran': 'আধা পাতা কুরআন',
  'habit_adhkar': 'আযকার',
  'habit_10_seerah': '১০ পাতা সীরাহ',
  'habit_20_seerah': '২০ পাতা সীরাহ',
  'habit_khatam_quran': 'খতমে কুরআন',
  'habit_no_backbiting': 'গিবত থেকে বিরত',
  'habit_good_parents': 'পিতামাতার সাথে ভালো ব্যবহার',
  'habit_charity': 'দান-সদকা',
  'habit_5_taka': '৫ টাকা দান',
  'habit_sleep': 'সময়মতো ঘুম',
  'habit_reduce_internet': 'ইন্টারনেট কমানো',
  'habit_no_internet': 'অপ্রয়োজনীয় ইন্টারনেট নেই',
  'habit_no_music': 'গান নেই',
  'habit_5min_dua': '৫ মিনিট দুআ',

  // Ramadan habits
  'habit_suhoor': 'সেহরি',
  'habit_iftar_dua': 'ইফতার দুআ',
  'habit_itikaf': 'ইতিকাফ',
  'habit_extra_quran': 'অতিরিক্ত কুরআন (১ পারা)',
  'habit_qiyam': 'কিয়ামুল লাইল',

  // Prayer Times Screen
  'prayer_times': 'নামাযের সময়',
  'fajr': 'ফজর',
  'sunrise': 'সূর্যোদয়',
  'dhuhr': 'যোহর',
  'asr': 'আসর',
  'maghrib': 'মাগরিব',
  'isha': 'ইশা',
  'seheri': 'সেহরি',
  'iftar': 'ইফতার',
  'seheri_ends': 'সেহরি শেষ',
  'iftar_time': 'ইফতার',
  'next_prayer': 'পরবর্তী নামায',
  'hours': 'ঘ',
  'minutes': 'মি',
  'hijri_date': 'হিজরি তারিখ',
  'location': 'অবস্থান',
  'select_city': 'শহর নির্বাচন',
  'city_updated': 'অবস্থান আপডেট হয়েছে',

  // Navigation
  'nav_more': 'আরও',

  // Forbidden Times
  'forbidden_times': 'নিষিদ্ধ সময়',
  'forbidden_after_fajr': 'ফজরের পর → সূর্যোদয়',
  'forbidden_zenith': 'দুহরের প্রাক্কালে (যোহরের আগে)',
  'forbidden_after_asr': 'আসরের পর → মাগরিব',

  // GPS Location
  'detect_location': 'অবস্থান সনাক্ত করুন',
  'detecting': 'সনাক্ত করা হচ্ছে...',
  'gps_location': 'জিপিএস অবস্থান',

  // Daily Content
  'daily_content': 'দৈনিক বিষয়বস্তু',
  'todays_hadith': 'আজকের হাদিস',
  'todays_ayat': 'আজকের আয়াত',

  // Dua
  'morning_evening_dua': 'সকাল-সন্ধ্যার দুআ',
  'morning_dua': 'সকালের দুআ',
  'evening_dua': 'সন্ধ্যার দুআ',

  // Hisnul Muslim
  'hisnul_muslim': 'হিসনুল মুসলিম',

  // AI Chat
  'ai_chat': 'AI সহায়ক',
};
