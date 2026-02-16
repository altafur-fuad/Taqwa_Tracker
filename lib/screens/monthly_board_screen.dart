import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/habit_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../data/default_habits.dart';
import '../data/ramadan_helper.dart';
import '../data/hijri_helper.dart';
import '../l10n/app_strings.dart';
import 'daily_view_screen.dart';

class MonthlyBoardScreen extends StatefulWidget {
  const MonthlyBoardScreen({super.key});

  @override
  State<MonthlyBoardScreen> createState() => _MonthlyBoardScreenState();
}

class _MonthlyBoardScreenState extends State<MonthlyBoardScreen>
    with TickerProviderStateMixin {
  final ScrollController _horizontalScrollController = ScrollController();
  final ScrollController _verticalScrollController = ScrollController();
  late AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToToday();
    });
  }

  void _scrollToToday() {
    final provider = context.read<HabitProvider>();
    final now = DateTime.now();
    if (provider.currentMonth.year == now.year &&
        provider.currentMonth.month == now.month) {
      final dayOffset = (now.day - 1) * 44.0;
      if (_horizontalScrollController.hasClients) {
        _horizontalScrollController.animateTo(
          dayOffset.clamp(
              0.0, _horizontalScrollController.position.maxScrollExtent),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
        );
      }
    }
  }

  @override
  void dispose() {
    _horizontalScrollController.dispose();
    _verticalScrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<HabitProvider, SettingsProvider>(
      builder: (context, provider, settings, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final isRamadan = settings.ramadanMode ||
            RamadanHelper.isRamadanMonth(
                provider.currentMonth.year, provider.currentMonth.month);

        return FadeTransition(
          opacity: _fadeController,
          child: Column(
            children: [
              if (isRamadan) _buildRamadanBanner(isDark),
              _buildMonthNavigation(provider, isDark),
              Expanded(child: _buildSyncedGrid(provider, isDark)),
              _buildBottomSummary(provider, isDark),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRamadanBanner(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A5C3A), Color(0xFF0D3B2C)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            const Text('🌙', style: TextStyle(fontSize: 24)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t(context, 'ramadan_active'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.accentGold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t(context, 'ramadan_subtitle'),
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            const Text('🕌', style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthNavigation(HabitProvider provider, bool isDark) {
    final monthName = DateFormat('MMMM yyyy').format(provider.currentMonth);
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    final hijriDate = HijriHelper.format(
      DateTime(provider.currentMonth.year, provider.currentMonth.month, 15),
      settings.language,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              provider.goToPreviousMonth();
              _fadeController.reset();
              _fadeController.forward();
            },
            icon: const Icon(Icons.chevron_left_rounded, size: 28),
            style: IconButton.styleFrom(
              backgroundColor:
                  isDark ? AppTheme.darkCard : AppTheme.lightCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              provider.goToToday();
              _scrollToToday();
            },
            child: Column(
              children: [
                Text(
                  monthName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppTheme.darkText : AppTheme.lightText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  hijriDate,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.accentGold,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    t(context, 'today'),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              provider.goToNextMonth();
              _fadeController.reset();
              _fadeController.forward();
            },
            icon: const Icon(Icons.chevron_right_rounded, size: 28),
            style: IconButton.styleFrom(
              backgroundColor:
                  isDark ? AppTheme.darkCard : AppTheme.lightCard,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSyncedGrid(HabitProvider provider, bool isDark) {
    final now = DateTime.now();
    final daysInMonth = provider.daysInMonth;
    final allHabits = provider.habits;

    // Build the list of rows (category headers + habit rows)
    final List<Widget> leftColumnItems = [];
    final List<Widget> rightColumnItems = [];
    String? lastCategory;

    for (int i = 0; i < allHabits.length; i++) {
      final habit = allHabits[i];

      if (habit.category != lastCategory) {
        lastCategory = habit.category;
        final emoji = DefaultHabits.getCategoryEmoji(habit.category);

        // Category header for left column
        leftColumnItems.add(
          Container(
            height: 32,
            padding: const EdgeInsets.only(left: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    t(context, habit.category),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryGreen,
                      letterSpacing: 0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );

        // Category header spacer for right column
        rightColumnItems.add(const SizedBox(height: 32));
      }

      // Habit name + count for left column
      final count = provider.getHabitMonthlyCount(habit.id!);
      int possibleDays;
      if (provider.currentMonth.year == now.year &&
          provider.currentMonth.month == now.month) {
        possibleDays = now.day;
      } else if (provider.currentMonth
          .isBefore(DateTime(now.year, now.month))) {
        possibleDays = daysInMonth;
      } else {
        possibleDays = 0;
      }

      leftColumnItems.add(
        SizedBox(
          height: 44,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    t(context, habit.name),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppTheme.darkText : AppTheme.lightText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: count > 0
                        ? AppTheme.primaryGreen.withValues(alpha: 0.12)
                        : (isDark
                            ? AppTheme.darkCard
                            : Colors.grey.withValues(alpha: 0.12)),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '$count/${possibleDays > 0 ? possibleDays : daysInMonth}',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: count > 0
                          ? AppTheme.primaryGreen
                          : (isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // Day cells for right column
      rightColumnItems.add(
        SizedBox(
          height: 44,
          child: Row(
            children: List.generate(daysInMonth, (dayIndex) {
              final day = dayIndex + 1;
              final dateStr = provider.dateString(day);
              final isFuture = provider.isFutureDate(day);
              final isCompleted = provider.isCompleted(habit.id!, dateStr);
              final date = DateTime(
                  provider.currentMonth.year,
                  provider.currentMonth.month,
                  day);
              final isToday = date.year == now.year &&
                  date.month == now.month &&
                  date.day == now.day;

              return GestureDetector(
                onTap: isFuture
                    ? null
                    : () {
                        HapticFeedback.lightImpact();
                        provider.toggleCompletion(habit.id!, dateStr);
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  width: 44,
                  height: 44,
                  padding: const EdgeInsets.all(4),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isFuture
                          ? (isDark
                              ? AppTheme.futureColor.withValues(alpha: 0.3)
                              : Colors.grey.withValues(alpha: 0.08))
                          : isCompleted
                              ? AppTheme.completedColor
                              : (isDark
                                  ? AppTheme.missedColor
                                      .withValues(alpha: 0.3)
                                  : Colors.grey.withValues(alpha: 0.15)),
                      borderRadius: BorderRadius.circular(8),
                      border: isToday
                          ? Border.all(
                              color: AppTheme.primaryGreen,
                              width: 2,
                            )
                          : null,
                      boxShadow: isCompleted
                          ? [
                              BoxShadow(
                                color: AppTheme.completedColor
                                    .withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 18,
                            )
                          : isFuture
                              ? null
                              : Icon(
                                  Icons.close_rounded,
                                  color: isDark
                                      ? AppTheme.darkTextSecondary
                                          .withValues(alpha: 0.4)
                                      : Colors.grey.withValues(alpha: 0.3),
                                  size: 14,
                                ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      );
    }

    return Row(
      children: [
        // Fixed left column (habit names)
        SizedBox(
          width: 140,
          child: Column(
            children: [
              // Day header spacer for left column
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
                ),
                child: Text(
                  t(context, 'habits'),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppTheme.darkTextSecondary
                        : AppTheme.lightTextSecondary,
                  ),
                ),
              ),
              // Scrollable habit names
              Expanded(
                child: SingleChildScrollView(
                  controller: _verticalScrollController,
                  child: Column(children: leftColumnItems),
                ),
              ),
            ],
          ),
        ),
        // Scrollable right section (day headers + grid)
        Expanded(
          child: SingleChildScrollView(
            controller: _horizontalScrollController,
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: daysInMonth * 44.0,
              child: Column(
                children: [
                  // Day headers
                  SizedBox(
                    height: 52,
                    child: Row(
                      children: List.generate(daysInMonth, (index) {
                        final day = index + 1;
                        final date = DateTime(
                            provider.currentMonth.year,
                            provider.currentMonth.month,
                            day);
                        final isToday = date.year == now.year &&
                            date.month == now.month &&
                            date.day == now.day;
                        final dayName = DateFormat('E').format(date);

                        return GestureDetector(
                          onTap: () {
                            if (!provider.isFutureDate(day)) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DailyViewScreen(date: date),
                                ),
                              ).then((_) => provider.loadData());
                            }
                          },
                          child: Container(
                            width: 44,
                            decoration: BoxDecoration(
                              color: isToday
                                  ? AppTheme.primaryGreen
                                      .withValues(alpha: 0.12)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  dayName.substring(0, 2),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: isToday
                                        ? AppTheme.primaryGreen
                                        : (isDark
                                            ? AppTheme.darkTextSecondary
                                            : AppTheme.lightTextSecondary),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? AppTheme.primaryGreen
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '$day',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: isToday
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: isToday
                                          ? Colors.white
                                          : (isDark
                                              ? AppTheme.darkText
                                              : AppTheme.lightText),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  // Grid body
                  Expanded(
                    child: NotificationListener<ScrollNotification>(
                      onNotification: (notification) {
                        if (notification is ScrollUpdateNotification) {
                          if (_verticalScrollController.hasClients) {
                            _verticalScrollController.jumpTo(
                              notification.metrics.pixels,
                            );
                          }
                        }
                        return false;
                      },
                      child: SingleChildScrollView(
                        child: Column(children: rightColumnItems),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSummary(HabitProvider provider, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryItem(
            t(context, 'done'),
            '${provider.totalCompleted}',
            AppTheme.completedColor,
            isDark,
          ),
          Container(
            width: 1,
            height: 30,
            color: isDark
                ? AppTheme.darkTextSecondary.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.2),
          ),
          _summaryItem(
            t(context, 'possible'),
            '${provider.totalPossible}',
            isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
            isDark,
          ),
          Container(
            width: 1,
            height: 30,
            color: isDark
                ? AppTheme.darkTextSecondary.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.2),
          ),
          _summaryItem(
            t(context, 'progress'),
            '${provider.completionPercent.toStringAsFixed(1)}%',
            AppTheme.accentGold,
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, Color color, bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isDark
                ? AppTheme.darkTextSecondary
                : AppTheme.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}
