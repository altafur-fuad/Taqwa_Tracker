import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/habit_provider.dart';
import '../database/database_helper.dart';
import '../services/notification_service.dart';
import '../services/prayer_time_service.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              t(context, 'nav_settings'),
              style:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
            centerTitle: true,
            backgroundColor:
                isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
            elevation: 0,
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // ── Appearance ──
              _buildSectionHeader(
                  t(context, 'appearance'), Icons.palette_outlined, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Column(
                  children: [
                    _buildThemeOption(context, settings, t(context, 'system'),
                        ThemeMode.system, Icons.brightness_auto, isDark),
                    _divider(isDark),
                    _buildThemeOption(context, settings, t(context, 'light'),
                        ThemeMode.light, Icons.light_mode_rounded, isDark),
                    _divider(isDark),
                    _buildThemeOption(context, settings, t(context, 'dark'),
                        ThemeMode.dark, Icons.dark_mode_rounded, isDark),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Ramadan ──
              _buildSectionHeader(
                  t(context, 'ramadan'), Icons.nightlight_round, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppTheme.accentGold.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.nightlight_round,
                            color: AppTheme.accentGold, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t(context, 'ramadan_mode'),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppTheme.darkText
                                    : AppTheme.lightText,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              t(context, 'ramadan_mode_desc'),
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? AppTheme.darkTextSecondary
                                    : AppTheme.lightTextSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: settings.ramadanMode,
                        onChanged: (val) {
                          settings.setRamadanMode(val);
                          Provider.of<HabitProvider>(context, listen: false)
                              .setRamadanMode(val);
                        },
                        activeTrackColor: AppTheme.accentGold.withValues(alpha: 0.5),
                        activeThumbColor: AppTheme.accentGold,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ── Location (Prayer Times) ──
              _buildSectionHeader(
                  t(context, 'location'), Icons.location_on_rounded, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.teal.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.mosque_rounded,
                        color: Colors.teal, size: 22),
                  ),
                  title: Text(
                    t(context, 'select_city'),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDark
                          ? AppTheme.darkText
                          : AppTheme.lightText,
                    ),
                  ),
                  subtitle: Text(
                    PrayerTimeService.instance.cityName,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showCityPicker(context, settings),
                ),
              ),
              const SizedBox(height: 24),

              // ── Reminders ──
              _buildSectionHeader(
                  t(context, 'reminders'), Icons.notifications_outlined, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryGreen
                                  .withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.notifications_active,
                                color: AppTheme.primaryGreen, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t(context, 'daily_reminder'),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? AppTheme.darkText
                                        : AppTheme.lightText,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  settings.reminderEnabled
                                      ? t(context, 'enabled')
                                      : t(context, 'disabled'),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: settings.reminderEnabled
                                        ? AppTheme.completedColor
                                        : (isDark
                                            ? AppTheme.darkTextSecondary
                                            : AppTheme.lightTextSecondary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: settings.reminderEnabled,
                            onChanged: (val) async {
                              await settings.setReminderEnabled(val);
                              if (val) {
                                await NotificationService.instance
                                    .scheduleDailyReminder(
                                        settings.reminderTime);
                              } else {
                                await NotificationService.instance
                                    .cancelAll();
                              }
                            },
                            activeTrackColor: AppTheme.primaryGreen.withValues(alpha: 0.5),
                            activeThumbColor: AppTheme.primaryGreen,
                          ),
                        ],
                      ),
                    ),
                    if (settings.reminderEnabled) ...[
                      _divider(isDark),
                      ListTile(
                        leading: const Icon(Icons.access_time_rounded,
                            color: AppTheme.primaryGreen),
                        title: Text(
                          t(context, 'reminder_time'),
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? AppTheme.darkText
                                : AppTheme.lightText,
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryGreen
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            settings.reminderTime.format(context),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                        ),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: settings.reminderTime,
                          );
                          if (picked != null) {
                            await settings.setReminderTime(picked);
                            if (settings.reminderEnabled) {
                              await NotificationService.instance
                                  .scheduleDailyReminder(picked);
                            }
                          }
                        },
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Language ──
              _buildSectionHeader(
                  t(context, 'language'), Icons.language_rounded, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Column(
                  children: [
                    _buildLanguageOption(
                        context, settings, 'English', 'EN', isDark),
                    _divider(isDark),
                    _buildLanguageOption(
                        context, settings, 'বাংলা', 'BN', isDark),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── Data ──
              _buildSectionHeader(
                  t(context, 'data'), Icons.storage_rounded, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.file_download_outlined,
                            color: Colors.blue, size: 22),
                      ),
                      title: Text(
                        t(context, 'export_data'),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppTheme.darkText
                              : AppTheme.lightText,
                        ),
                      ),
                      subtitle: Text(
                        t(context, 'export_desc'),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                      onTap: () async {
                        final data =
                            await DatabaseHelper.instance.exportData();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  '${t(context, 'data_exported')}: ${data.length} ${t(context, 'records')}'),
                              backgroundColor: AppTheme.primaryGreen,
                            ),
                          );
                        }
                      },
                    ),
                    _divider(isDark),
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.delete_forever_rounded,
                            color: Colors.red, size: 22),
                      ),
                      title: Text(
                        t(context, 'reset_all'),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                      ),
                      subtitle: Text(
                        t(context, 'reset_desc'),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                      onTap: () => _showResetDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ── About ──
              _buildSectionHeader(
                  t(context, 'about'), Icons.info_outline_rounded, isDark),
              const SizedBox(height: 8),
              _buildCard(
                isDark: isDark,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppTheme.primaryGreen,
                              AppTheme.primaryGreenLight,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.mosque_rounded,
                            color: Colors.white, size: 28),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        t(context, 'app_name'),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? AppTheme.darkText
                              : AppTheme.lightText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t(context, 'version'),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        t(context, 'about_desc'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: isDark
                ? AppTheme.darkTextSecondary
                : AppTheme.lightTextSecondary,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppTheme.darkTextSecondary
                  : AppTheme.lightTextSecondary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required bool isDark, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _divider(bool isDark) {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: isDark
          ? Colors.white.withValues(alpha: 0.06)
          : Colors.black.withValues(alpha: 0.06),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    SettingsProvider settings,
    String label,
    ThemeMode mode,
    IconData icon,
    bool isDark,
  ) {
    final isSelected = settings.themeMode == mode;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected
            ? AppTheme.primaryGreen
            : (isDark
                ? AppTheme.darkTextSecondary
                : AppTheme.lightTextSecondary),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected
              ? AppTheme.primaryGreen
              : (isDark ? AppTheme.darkText : AppTheme.lightText),
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle_rounded,
              color: AppTheme.primaryGreen, size: 22)
          : null,
      onTap: () => settings.setThemeMode(mode),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    SettingsProvider settings,
    String label,
    String code,
    bool isDark,
  ) {
    final isSelected = settings.language == code;
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryGreen.withValues(alpha: 0.15)
              : (isDark ? AppTheme.darkCard : Colors.grey.withValues(alpha: 0.1)),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          code,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? AppTheme.primaryGreen
                : (isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary),
          ),
        ),
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected
              ? AppTheme.primaryGreen
              : (isDark ? AppTheme.darkText : AppTheme.lightText),
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle_rounded,
              color: AppTheme.primaryGreen, size: 22)
          : null,
      onTap: () => settings.setLanguage(code),
    );
  }

  void _showResetDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            const Icon(Icons.warning_rounded, color: Colors.red, size: 24),
            const SizedBox(width: 8),
            Text(
              t(context, 'reset_title'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDark ? AppTheme.darkText : AppTheme.lightText,
              ),
            ),
          ],
        ),
        content: Text(
          t(context, 'reset_warning'),
          style: TextStyle(
            fontSize: 14,
            color: isDark
                ? AppTheme.darkTextSecondary
                : AppTheme.lightTextSecondary,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              t(context, 'cancel'),
              style: TextStyle(
                color: isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary,
              ),
            ),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await DatabaseHelper.instance.resetAllData();
              if (context.mounted) {
                Provider.of<HabitProvider>(context, listen: false).loadData();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(t(context, 'all_data_reset')),
                    backgroundColor: AppTheme.primaryGreen,
                  ),
                );
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              t(context, 'reset'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showCityPicker(BuildContext context, SettingsProvider settings) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lang = settings.language;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppTheme.darkCard : AppTheme.lightCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                t(context, 'select_city'),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppTheme.darkText : AppTheme.lightText,
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: PrayerCities.cities.length,
                  itemBuilder: (context, index) {
                    final city = PrayerCities.cities[index];
                    final cityName = lang == 'BN'
                        ? city['nameBn'] as String
                        : city['name'] as String;
                    final isSelected =
                        PrayerTimeService.instance.cityName ==
                            city['name'];
                    return ListTile(
                      leading: Icon(
                        Icons.location_city_rounded,
                        color: isSelected
                            ? AppTheme.primaryGreen
                            : (isDark
                                ? AppTheme.darkTextSecondary
                                : AppTheme.lightTextSecondary),
                      ),
                      title: Text(
                        cityName,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: isSelected
                              ? AppTheme.primaryGreen
                              : (isDark
                                  ? AppTheme.darkText
                                  : AppTheme.lightText),
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle_rounded,
                              color: AppTheme.primaryGreen, size: 22)
                          : null,
                      onTap: () async {
                        await PrayerTimeService.instance.setLocation(
                          (city['lat'] as num).toDouble(),
                          (city['lng'] as num).toDouble(),
                          city['name'] as String,
                        );
                        if (ctx.mounted) Navigator.of(ctx).pop();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  '${t(context, 'city_updated')}: $cityName'),
                              backgroundColor: AppTheme.primaryGreen,
                            ),
                          );
                          // Force rebuild by re-setting language
                          settings.setLanguage(settings.language);
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
