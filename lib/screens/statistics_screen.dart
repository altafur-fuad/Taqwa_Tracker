import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../database/database_helper.dart';
import '../models/habit.dart';
import '../theme/app_theme.dart';
import '../l10n/app_strings.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  final DatabaseHelper _db = DatabaseHelper.instance;
  late AnimationController _fadeController;

  List<Habit> _habits = [];
  Map<int, int> _monthlyCounts = {};
  int _totalCompleted = 0;
  int _totalPossible = 0;
  final Map<int, int> _longestStreaks = {};
  final Map<int, int> _currentStreaks = {};
  String _bestHabit = '';
  String _worstHabit = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _loadStats();
  }

  Future<void> _loadStats() async {
    final now = DateTime.now();
    _habits = await _db.getActiveHabits();
    _monthlyCounts =
        await _db.getCompletionCountsForMonth(now.year, now.month);
    _totalCompleted = await _db.getTotalCompletedForMonth(now.year, now.month);
    _totalPossible = now.day * _habits.length;

    for (final habit in _habits) {
      _longestStreaks[habit.id!] = await _db.getLongestStreak(habit.id!);
      _currentStreaks[habit.id!] = await _db.getCurrentStreak(habit.id!);
    }

    // Find best and worst habits
    if (_habits.isNotEmpty) {
      int maxCount = -1;
      int minCount = now.day + 1;
      String bestKey = '';
      String worstKey = '';

      for (final habit in _habits) {
        final count = _monthlyCounts[habit.id] ?? 0;
        if (count > maxCount) {
          maxCount = count;
          bestKey = habit.name;
        }
        if (count < minCount) {
          minCount = count;
          worstKey = habit.name;
        }
      }
      _bestHabit = bestKey;
      _worstHabit = worstKey;
    }

    setState(() => _isLoading = false);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          t(context, 'statistics'),
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : FadeTransition(
              opacity: _fadeController,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildOverallCard(isDark),
                  const SizedBox(height: 16),
                  _buildHighlightCards(isDark),
                  const SizedBox(height: 16),
                  _buildCompletionChart(isDark),
                  const SizedBox(height: 16),
                  _buildHabitBreakdown(isDark),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _buildOverallCard(bool isDark) {
    final percent = _totalPossible > 0
        ? (_totalCompleted / _totalPossible * 100)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1A3A2A), const Color(0xFF152238)]
              : [const Color(0xFFE8F5E9), const Color(0xFFE3F2FD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            t(context, 'monthly_completion'),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppTheme.darkTextSecondary
                  : AppTheme.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 16),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: CircularProgressIndicator(
                  value: percent / 100,
                  strokeWidth: 8,
                  backgroundColor: isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.06),
                  valueColor: AlwaysStoppedAnimation(
                    percent >= 70
                        ? AppTheme.completedColor
                        : percent >= 40
                            ? AppTheme.accentGold
                            : AppTheme.missedColor,
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    '${percent.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: isDark ? AppTheme.darkText : AppTheme.lightText,
                    ),
                  ),
                  Text(
                    '$_totalCompleted/$_totalPossible ${t(context, 'of_completed')}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark
                          ? AppTheme.darkTextSecondary
                          : AppTheme.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightCards(bool isDark) {
    return Row(
      children: [
        Expanded(
          child: _highlightCard(
            icon: Icons.emoji_events_rounded,
            title: t(context, 'best_habit'),
            value: t(context, _bestHabit),
            subtitle:
                '${_monthlyCounts[_habits.firstWhere((h) => h.name == _bestHabit, orElse: () => _habits.first).id] ?? 0} ${t(context, 'days')}',
            color: AppTheme.completedColor,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _highlightCard(
            icon: Icons.trending_up_rounded,
            title: t(context, 'needs_work'),
            value: t(context, _worstHabit),
            subtitle:
                '${_monthlyCounts[_habits.firstWhere((h) => h.name == _worstHabit, orElse: () => _habits.first).id] ?? 0} ${t(context, 'days')}',
            color: AppTheme.accentGold,
            isDark: isDark,
          ),
        ),
      ],
    );
  }

  Widget _highlightCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppTheme.darkTextSecondary
                  : AppTheme.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isDark ? AppTheme.darkText : AppTheme.lightText,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionChart(bool isDark) {
    // Sort habits by completion count, take top 8
    final sortedHabits = List<Habit>.from(_habits);
    sortedHabits
        .sort((a, b) => (_monthlyCounts[b.id] ?? 0) - (_monthlyCounts[a.id] ?? 0));
    final topHabits = sortedHabits.take(8).toList();

    if (topHabits.isEmpty) return const SizedBox.shrink();

    final now = DateTime.now();
    final maxDays = now.day.toDouble();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t(context, 'top_habits_month'),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isDark ? AppTheme.darkText : AppTheme.lightText,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxDays,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    tooltipRoundedRadius: 8,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final habit = topHabits[group.x.toInt()];
                      return BarTooltipItem(
                        '${t(context, habit.name)}\n${rod.toY.toInt()} ${t(context, 'days')}',
                        TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 32,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx >= 0 && idx < topHabits.length) {
                          final name = t(context, topHabits[idx].name);
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              name.length > 5
                                  ? '${name.substring(0, 5)}..'
                                  : name,
                              style: TextStyle(
                                fontSize: 9,
                                color: isDark
                                    ? AppTheme.darkTextSecondary
                                    : AppTheme.lightTextSecondary,
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: topHabits.asMap().entries.map((entry) {
                  final count =
                      (_monthlyCounts[entry.value.id] ?? 0).toDouble();
                  final ratio = maxDays > 0 ? count / maxDays : 0;

                  Color barColor;
                  if (ratio >= 0.7) {
                    barColor = AppTheme.completedColor;
                  } else if (ratio >= 0.4) {
                    barColor = AppTheme.accentGold;
                  } else {
                    barColor = AppTheme.missedColor;
                  }

                  return BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                        toY: count,
                        width: 16,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                        gradient: LinearGradient(
                          colors: [
                            barColor,
                            barColor.withValues(alpha: 0.6),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitBreakdown(bool isDark) {
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t(context, 'habit_breakdown'),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isDark ? AppTheme.darkText : AppTheme.lightText,
            ),
          ),
          const SizedBox(height: 16),
          ...(_habits.map((habit) {
            final count = _monthlyCounts[habit.id] ?? 0;
            final progress = now.day > 0 ? count / now.day : 0.0;
            final longest = _longestStreaks[habit.id] ?? 0;
            final current = _currentStreaks[habit.id] ?? 0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          t(context, habit.name),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppTheme.darkText
                                : AppTheme.lightText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '$count/${now.day}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: progress >= 0.7
                              ? AppTheme.completedColor
                              : progress >= 0.4
                                  ? AppTheme.accentGold
                                  : AppTheme.missedColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : Colors.black.withValues(alpha: 0.06),
                      valueColor: AlwaysStoppedAnimation(
                        progress >= 0.7
                            ? AppTheme.completedColor
                            : progress >= 0.4
                                ? AppTheme.accentGold
                                : AppTheme.missedColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${t(context, 'current_streak')}: $current ${t(context, 'days')}',
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${t(context, 'longest_streak')}: $longest ${t(context, 'days')}',
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark
                              ? AppTheme.darkTextSecondary
                              : AppTheme.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          })),
        ],
      ),
    );
  }
}
