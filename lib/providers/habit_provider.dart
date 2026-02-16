import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/habit.dart';
import '../data/default_habits.dart';
import '../data/ramadan_helper.dart';

class HabitProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper.instance;

  List<Habit> _habits = [];
  Map<int, Map<String, bool>> _completions = {};
  Map<int, int> _monthlyCounts = {};
  int _totalCompleted = 0;
  bool _ramadanMode = false;

  DateTime _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  List<Habit> get habits {
    if (_ramadanMode) {
      // Combine regular + Ramadan habits
      final now = DateTime.now();
      final isLast10 = RamadanHelper.isLast10Days(now);
      final ramadanHabits = DefaultHabits.ramadanHabits.where((h) {
        // Itikaf only in last 10 days
        if (h.name == 'habit_itikaf' && !isLast10) return false;
        return true;
      }).toList();
      // Give Ramadan habits fake IDs starting from 9000
      final ramadanWithIds = ramadanHabits.asMap().entries.map((e) {
        return Habit(
          id: 9000 + e.key,
          name: e.value.name,
          category: e.value.category,
          displayOrder: e.value.displayOrder,
          isActive: true,
        );
      }).toList();
      return [..._habits, ...ramadanWithIds];
    }
    return _habits;
  }

  Map<int, Map<String, bool>> get completions => _completions;
  Map<int, int> get monthlyCounts => _monthlyCounts;
  int get totalCompleted => _totalCompleted;
  DateTime get currentMonth => _currentMonth;
  bool get ramadanMode => _ramadanMode;

  void setRamadanMode(bool value) {
    _ramadanMode = value;
    notifyListeners();
  }

  int get daysInMonth {
    return DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
  }

  int get totalPossible {
    final now = DateTime.now();
    int days;
    if (_currentMonth.year == now.year && _currentMonth.month == now.month) {
      days = now.day;
    } else if (_currentMonth.isBefore(DateTime(now.year, now.month))) {
      days = daysInMonth;
    } else {
      days = 0;
    }
    return days * habits.length;
  }

  double get completionPercent {
    if (totalPossible == 0) return 0;
    return (_totalCompleted / totalPossible) * 100;
  }

  Future<void> loadData() async {
    _habits = await _db.getActiveHabits();
    await _loadMonthData();
    notifyListeners();
  }

  Future<void> _loadMonthData() async {
    _completions = await _db.getAllCompletionsForMonth(
        _currentMonth.year, _currentMonth.month);
    _monthlyCounts = await _db.getCompletionCountsForMonth(
        _currentMonth.year, _currentMonth.month);
    _totalCompleted = await _db.getTotalCompletedForMonth(
        _currentMonth.year, _currentMonth.month);
  }

  Future<void> toggleCompletion(int habitId, String date) async {
    await _db.toggleCompletion(habitId, date);
    await _loadMonthData();
    notifyListeners();
  }

  void goToPreviousMonth() {
    _currentMonth =
        DateTime(_currentMonth.year, _currentMonth.month - 1);
    _loadMonthData().then((_) => notifyListeners());
  }

  void goToNextMonth() {
    _currentMonth =
        DateTime(_currentMonth.year, _currentMonth.month + 1);
    _loadMonthData().then((_) => notifyListeners());
  }

  void goToToday() {
    _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
    _loadMonthData().then((_) => notifyListeners());
  }

  bool isCompleted(int habitId, String date) {
    return _completions[habitId]?[date] ?? false;
  }

  int getHabitMonthlyCount(int habitId) {
    return _monthlyCounts[habitId] ?? 0;
  }

  bool isFutureDate(int day) {
    final now = DateTime.now();
    final checkDate =
        DateTime(_currentMonth.year, _currentMonth.month, day);
    return checkDate.isAfter(DateTime(now.year, now.month, now.day));
  }

  String dateString(int day) {
    return '${_currentMonth.year.toString().padLeft(4, '0')}-${_currentMonth.month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
  }
}
