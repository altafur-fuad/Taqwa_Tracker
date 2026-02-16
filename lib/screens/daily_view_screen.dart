import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/habit.dart';
import '../theme/app_theme.dart';
import '../data/default_habits.dart';
import '../l10n/app_strings.dart';

class DailyViewScreen extends StatefulWidget {
  final DateTime date;
  const DailyViewScreen({super.key, required this.date});

  @override
  State<DailyViewScreen> createState() => _DailyViewScreenState();
}

class _DailyViewScreenState extends State<DailyViewScreen>
    with SingleTickerProviderStateMixin {
  final DatabaseHelper _db = DatabaseHelper.instance;
  List<Habit> _habits = [];
  Map<int, bool> _completions = {};
  final TextEditingController _noteController = TextEditingController();
  late AnimationController _fadeController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _loadData();
  }

  Future<void> _loadData() async {
    _habits = await _db.getActiveHabits();
    final dateStr = _formatDate(widget.date);
    final completions = await _db.getCompletionsForDate(dateStr);
    _completions = {for (var c in completions) c.habitId: c.completed};

    final note = await _db.getNoteForDate(dateStr);
    if (note != null) {
      _noteController.text = note.text;
    }

    setState(() => _isLoading = false);
    _fadeController.forward();
  }

  String _formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  int get _completed =>
      _completions.values.where((v) => v).length;

  int get _total => _habits.length;

  Future<void> _toggleHabit(int habitId) async {
    HapticFeedback.lightImpact();
    final dateStr = _formatDate(widget.date);
    await _db.toggleCompletion(habitId, dateStr);
    final completions = await _db.getCompletionsForDate(dateStr);
    setState(() {
      _completions = {for (var c in completions) c.habitId: c.completed};
    });
  }

  Future<void> _saveNote() async {
    await _db.saveNote(_formatDate(widget.date), _noteController.text);
  }

  @override
  void dispose() {
    _saveNote();
    _noteController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          DateFormat('EEEE, MMM d').format(widget.date),
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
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
                  _buildSummaryCard(isDark),
                  const SizedBox(height: 20),
                  _buildGroupedHabits(isDark),
                  const SizedBox(height: 20),
                  _buildNoteSection(isDark),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryCard(bool isDark) {
    final percent = _total > 0 ? (_completed / _total * 100) : 0.0;
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _summaryItem(t(context, 'completed'), '$_completed',
              AppTheme.completedColor),
          _summaryItem(
              t(context, 'total'),
              '$_total',
              isDark
                  ? AppTheme.darkTextSecondary
                  : AppTheme.lightTextSecondary),
          _summaryItem(t(context, 'progress'), '${percent.toStringAsFixed(0)}%',
              AppTheme.accentGold),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: color.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildGroupedHabits(bool isDark) {
    final grouped = <String, List<Habit>>{};
    for (final habit in _habits) {
      grouped.putIfAbsent(habit.category, () => []).add(habit);
    }

    return Column(
      children: grouped.entries.map((entry) {
        final emoji = DefaultHabits.getCategoryEmoji(entry.key);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 8, top: 8),
              child: Row(
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 6),
                  Text(
                    t(context, entry.key),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            ...entry.value.map((habit) {
              final isCompleted = _completions[habit.id] ?? false;
              return _buildHabitTile(habit, isCompleted, isDark);
            }),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildHabitTile(Habit habit, bool isCompleted, bool isDark) {
    return GestureDetector(
      onTap: () => _toggleHabit(habit.id!),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isCompleted
              ? AppTheme.completedColor.withValues(alpha: 0.12)
              : (isDark ? AppTheme.darkCard : AppTheme.lightCard),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isCompleted
                ? AppTheme.completedColor.withValues(alpha: 0.4)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: isCompleted
              ? [
                  BoxShadow(
                    color: AppTheme.completedColor.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppTheme.completedColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isCompleted
                      ? AppTheme.completedColor
                      : (isDark
                          ? AppTheme.darkTextSecondary
                          : Colors.grey.withValues(alpha: 0.4)),
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check_rounded,
                      color: Colors.white, size: 18)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                t(context, habit.name),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isCompleted
                      ? AppTheme.completedColor
                      : (isDark ? AppTheme.darkText : AppTheme.lightText),
                  decoration: isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
            if (isCompleted)
              Text(
                t(context, 'done_check'),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.completedColor.withValues(alpha: 0.8),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Row(
            children: [
              Icon(
                Icons.edit_note_rounded,
                size: 20,
                color: isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                t(context, 'daily_note'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppTheme.darkText : AppTheme.lightText,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? AppTheme.darkTextSecondary.withValues(alpha: 0.15)
                  : Colors.grey.withValues(alpha: 0.15),
            ),
          ),
          child: TextField(
            controller: _noteController,
            maxLines: 4,
            onChanged: (_) => _saveNote(),
            style: TextStyle(
              fontSize: 14,
              color: isDark ? AppTheme.darkText : AppTheme.lightText,
              height: 1.5,
            ),
            decoration: InputDecoration(
              hintText: t(context, 'note_hint'),
              hintStyle: TextStyle(
                color: isDark
                    ? AppTheme.darkTextSecondary
                    : AppTheme.lightTextSecondary,
                fontSize: 14,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }
}
