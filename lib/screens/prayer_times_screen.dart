import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/prayer_time_service.dart';
import '../data/hijri_helper.dart';
import '../data/ramadan_helper.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  Timer? _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeController.forward();

    // Update every minute
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settings = Provider.of<SettingsProvider>(context);
    final service = PrayerTimeService.instance;
    final times = service.getTimes(_now);
    final nextPrayer = service.getNextPrayer(_now);
    final isRamadan = settings.ramadanMode || RamadanHelper.isRamadanDate(_now);
    final hijriDate = HijriHelper.format(_now, settings.language);

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeController,
        child: CustomScrollView(
          slivers: [
            // ── Beautiful Header ──
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 20,
                  right: 20,
                  bottom: 24,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFF0A2F23), const Color(0xFF0F1A2E)]
                        : [const Color(0xFF1A5C3A), const Color(0xFF0D3B2C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          t(context, 'prayer_times'),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const Text('🕌', style: TextStyle(fontSize: 28)),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Hijri date
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.calendar_month_rounded,
                              color: AppTheme.accentGold, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            hijriDate,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.accentGold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),

                    // City
                    Row(
                      children: [
                        Icon(Icons.location_on_rounded,
                            color: Colors.white.withValues(alpha: 0.6),
                            size: 14),
                        const SizedBox(width: 4),
                        Text(
                          service.cityName,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Next prayer countdown
                    _buildNextPrayerCard(nextPrayer, isDark),
                  ],
                ),
              ),
            ),

            // ── Seheri / Iftar (Ramadan only) ──
            if (isRamadan)
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildSeheriIftarCard(
                          emoji: '🌙',
                          label: t(context, 'seheri'),
                          sublabel: t(context, 'seheri_ends'),
                          time: PrayerTimeService.formatTime(times.fajr),
                          color: const Color(0xFF1A237E),
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSeheriIftarCard(
                          emoji: '🌅',
                          label: t(context, 'iftar'),
                          sublabel: t(context, 'iftar_time'),
                          time: PrayerTimeService.formatTime(times.maghrib),
                          color: const Color(0xFFBF360C),
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // ── Prayer Times Grid ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildPrayerRow(
                      icon: Icons.nightlight_round,
                      name: t(context, 'fajr'),
                      time: PrayerTimeService.formatTime(times.fajr),
                      isNext: nextPrayer.name == 'fajr',
                      isDark: isDark,
                    ),
                    _buildPrayerRow(
                      icon: Icons.wb_sunny_rounded,
                      name: t(context, 'sunrise'),
                      time: PrayerTimeService.formatTime(times.sunrise),
                      isNext: nextPrayer.name == 'sunrise',
                      isDark: isDark,
                      isSunrise: true,
                    ),
                    _buildPrayerRow(
                      icon: Icons.wb_sunny_outlined,
                      name: t(context, 'dhuhr'),
                      time: PrayerTimeService.formatTime(times.dhuhr),
                      isNext: nextPrayer.name == 'dhuhr',
                      isDark: isDark,
                    ),
                    _buildPrayerRow(
                      icon: Icons.wb_twilight_rounded,
                      name: t(context, 'asr'),
                      time: PrayerTimeService.formatTime(times.asr),
                      isNext: nextPrayer.name == 'asr',
                      isDark: isDark,
                    ),
                    _buildPrayerRow(
                      icon: Icons.nights_stay_rounded,
                      name: t(context, 'maghrib'),
                      time: PrayerTimeService.formatTime(times.maghrib),
                      isNext: nextPrayer.name == 'maghrib',
                      isDark: isDark,
                    ),
                    _buildPrayerRow(
                      icon: Icons.dark_mode_rounded,
                      name: t(context, 'isha'),
                      time: PrayerTimeService.formatTime(times.isha),
                      isNext: nextPrayer.name == 'isha',
                      isDark: isDark,
                    ),
                  ],
                ),
              ),
            ),

            // ── Forbidden Prayer Times (নিষিদ্ধ সময়) ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.block_rounded,
                              color: Colors.red, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          t(context, 'forbidden_times'),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppTheme.darkText
                                : AppTheme.lightText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...service.getForbiddenTimes(_now).map(
                      (period) => _buildForbiddenRow(
                        name: t(context, period.nameKey),
                        startTime:
                            PrayerTimeService.formatTime(period.start),
                        endTime: PrayerTimeService.formatTime(period.end),
                        isActive: period.isActive,
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }

  Widget _buildNextPrayerCard(NextPrayer next, bool isDark) {
    final hours = next.remaining.inHours;
    final minutes = next.remaining.inMinutes % 60;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppTheme.accentGold.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.accentGold.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.access_time_rounded,
                color: AppTheme.accentGold, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t(context, 'next_prayer'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  t(context, next.name),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                PrayerTimeService.formatTime(next.time),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.accentGold,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${hours > 0 ? "$hours${t(context, "hours")} " : ""}$minutes${t(context, "minutes")}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primaryGreenLight,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSeheriIftarCard({
    required String emoji,
    required String label,
    required String sublabel,
    required String time,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: isDark ? 0.4 : 0.15),
            color.withValues(alpha: isDark ? 0.2 : 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppTheme.lightText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            time,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: isDark ? AppTheme.accentGold : color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            sublabel,
            style: TextStyle(
              fontSize: 11,
              color: isDark
                  ? AppTheme.darkTextSecondary
                  : AppTheme.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerRow({
    required IconData icon,
    required String name,
    required String time,
    required bool isNext,
    required bool isDark,
    bool isSunrise = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isNext
            ? AppTheme.primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1)
            : (isDark ? AppTheme.darkCard : AppTheme.lightCard),
        borderRadius: BorderRadius.circular(14),
        border: isNext
            ? Border.all(
                color: AppTheme.primaryGreen.withValues(alpha: 0.4),
                width: 1.5)
            : null,
        boxShadow: isNext
            ? [
                BoxShadow(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isNext
                  ? AppTheme.primaryGreen.withValues(alpha: 0.2)
                  : (isSunrise
                      ? Colors.orange.withValues(alpha: 0.12)
                      : AppTheme.primaryGreen.withValues(alpha: 0.08)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isNext
                  ? AppTheme.primaryGreen
                  : (isSunrise
                      ? Colors.orange
                      : (isDark
                          ? AppTheme.darkTextSecondary
                          : AppTheme.lightTextSecondary)),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                color: isNext
                    ? AppTheme.primaryGreen
                    : (isDark ? AppTheme.darkText : AppTheme.lightText),
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isNext
                  ? AppTheme.primaryGreen
                  : (isDark ? AppTheme.darkText : AppTheme.lightText),
            ),
          ),
          if (isNext) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                '▶',
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildForbiddenRow({
    required String name,
    required String startTime,
    required String endTime,
    required bool isActive,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.red.withValues(alpha: isDark ? 0.2 : 0.08)
            : (isDark ? AppTheme.darkCard : AppTheme.lightCard),
        borderRadius: BorderRadius.circular(12),
        border: isActive
            ? Border.all(
                color: Colors.red.withValues(alpha: 0.4), width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Icon(
            isActive ? Icons.warning_amber_rounded : Icons.block_rounded,
            color: isActive
                ? Colors.red
                : (isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive
                        ? Colors.red
                        : (isDark ? AppTheme.darkText : AppTheme.lightText),
                  ),
                ),
                if (isActive)
                  Text(
                    '⚠ এখন নিষিদ্ধ সময়',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.red.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '$startTime - $endTime',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isActive
                  ? Colors.red
                  : (isDark ? AppTheme.darkText : AppTheme.lightText),
            ),
          ),
        ],
      ),
    );
  }
}
