import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'db_helper_stub.dart'
    if (dart.library.js_interop) 'db_helper_web.dart'
    if (dart.library.html) 'db_helper_web.dart';
import '../models/habit.dart';
import '../models/completion.dart';
import '../models/daily_note.dart';
import '../data/default_habits.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('taqwa_tracker.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    if (kIsWeb) {
      await initWebDatabase();
      return await openDatabase(
        filePath,
        version: 1,
        onCreate: _createDB,
      );
    }
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE habits(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        display_order INTEGER NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE completions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        habit_id INTEGER NOT NULL,
        date TEXT NOT NULL,
        completed INTEGER NOT NULL DEFAULT 0,
        UNIQUE(habit_id, date),
        FOREIGN KEY (habit_id) REFERENCES habits(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL UNIQUE,
        text TEXT NOT NULL
      )
    ''');

    // Preload default habits
    for (final habit in DefaultHabits.all) {
      await db.insert('habits', habit.toMap());
    }
  }

  // ─── Habits ───

  Future<List<Habit>> getActiveHabits() async {
    final db = await database;
    final result = await db.query(
      'habits',
      where: 'is_active = ?',
      whereArgs: [1],
      orderBy: 'display_order ASC',
    );
    return result.map((map) => Habit.fromMap(map)).toList();
  }

  Future<List<Habit>> getAllHabits() async {
    final db = await database;
    final result = await db.query('habits', orderBy: 'display_order ASC');
    return result.map((map) => Habit.fromMap(map)).toList();
  }

  Future<int> insertHabit(Habit habit) async {
    final db = await database;
    return await db.insert('habits', habit.toMap());
  }

  Future<void> updateHabit(Habit habit) async {
    final db = await database;
    await db.update(
      'habits',
      habit.toMap(),
      where: 'id = ?',
      whereArgs: [habit.id],
    );
  }

  Future<void> softDeleteHabit(int id) async {
    final db = await database;
    await db.update(
      'habits',
      {'is_active': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ─── Completions ───

  Future<void> toggleCompletion(int habitId, String date) async {
    final db = await database;
    final existing = await db.query(
      'completions',
      where: 'habit_id = ? AND date = ?',
      whereArgs: [habitId, date],
    );

    if (existing.isEmpty) {
      await db.insert('completions', {
        'habit_id': habitId,
        'date': date,
        'completed': 1,
      });
    } else {
      final current = existing.first['completed'] as int;
      await db.update(
        'completions',
        {'completed': current == 1 ? 0 : 1},
        where: 'habit_id = ? AND date = ?',
        whereArgs: [habitId, date],
      );
    }
  }

  Future<Map<String, bool>> getCompletionsForMonth(
      int habitId, int year, int month) async {
    final db = await database;
    final startDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-01';
    final endDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-31';

    final result = await db.query(
      'completions',
      where: 'habit_id = ? AND date >= ? AND date <= ?',
      whereArgs: [habitId, startDate, endDate],
    );

    final map = <String, bool>{};
    for (final row in result) {
      map[row['date'] as String] = (row['completed'] as int) == 1;
    }
    return map;
  }

  Future<Map<int, Map<String, bool>>> getAllCompletionsForMonth(
      int year, int month) async {
    final db = await database;
    final startDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-01';
    final endDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-31';

    final result = await db.query(
      'completions',
      where: 'date >= ? AND date <= ?',
      whereArgs: [startDate, endDate],
    );

    final map = <int, Map<String, bool>>{};
    for (final row in result) {
      final habitId = row['habit_id'] as int;
      final date = row['date'] as String;
      final completed = (row['completed'] as int) == 1;
      map.putIfAbsent(habitId, () => {});
      map[habitId]![date] = completed;
    }
    return map;
  }

  Future<List<Completion>> getCompletionsForDate(String date) async {
    final db = await database;
    final result = await db.query(
      'completions',
      where: 'date = ?',
      whereArgs: [date],
    );
    return result.map((map) => Completion.fromMap(map)).toList();
  }

  Future<int> getTotalCompletedForMonth(int year, int month) async {
    final db = await database;
    final startDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-01';
    final endDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-31';

    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM completions WHERE date >= ? AND date <= ? AND completed = 1',
      [startDate, endDate],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // ─── Statistics ───

  Future<int> getLongestStreak(int habitId) async {
    final db = await database;
    final result = await db.query(
      'completions',
      where: 'habit_id = ? AND completed = 1',
      whereArgs: [habitId],
      orderBy: 'date ASC',
    );

    if (result.isEmpty) return 0;

    int maxStreak = 1;
    int currentStreak = 1;

    for (int i = 1; i < result.length; i++) {
      final prevDate = DateTime.parse(result[i - 1]['date'] as String);
      final currDate = DateTime.parse(result[i]['date'] as String);
      final diff = currDate.difference(prevDate).inDays;

      if (diff == 1) {
        currentStreak++;
        if (currentStreak > maxStreak) maxStreak = currentStreak;
      } else {
        currentStreak = 1;
      }
    }

    return maxStreak;
  }

  Future<int> getCurrentStreak(int habitId) async {
    final db = await database;
    final result = await db.query(
      'completions',
      where: 'habit_id = ? AND completed = 1',
      whereArgs: [habitId],
      orderBy: 'date DESC',
    );

    if (result.isEmpty) return 0;

    int streak = 0;
    DateTime checkDate = DateTime.now();
    // Start from today or yesterday
    final todayStr =
        '${checkDate.year}-${checkDate.month.toString().padLeft(2, '0')}-${checkDate.day.toString().padLeft(2, '0')}';
    final yesterdayDate = checkDate.subtract(const Duration(days: 1));
    final yesterdayStr =
        '${yesterdayDate.year}-${yesterdayDate.month.toString().padLeft(2, '0')}-${yesterdayDate.day.toString().padLeft(2, '0')}';

    final dates = result.map((r) => r['date'] as String).toSet();

    if (dates.contains(todayStr)) {
      checkDate = DateTime.now();
    } else if (dates.contains(yesterdayStr)) {
      checkDate = yesterdayDate;
    } else {
      return 0;
    }

    while (true) {
      final dateStr =
          '${checkDate.year}-${checkDate.month.toString().padLeft(2, '0')}-${checkDate.day.toString().padLeft(2, '0')}';
      if (dates.contains(dateStr)) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  Future<Map<int, int>> getCompletionCountsForMonth(
      int year, int month) async {
    final db = await database;
    final startDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-01';
    final endDate =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-31';

    final result = await db.rawQuery(
      'SELECT habit_id, COUNT(*) as count FROM completions WHERE date >= ? AND date <= ? AND completed = 1 GROUP BY habit_id',
      [startDate, endDate],
    );

    final map = <int, int>{};
    for (final row in result) {
      map[row['habit_id'] as int] = row['count'] as int;
    }
    return map;
  }

  // ─── Notes ───

  Future<DailyNote?> getNoteForDate(String date) async {
    final db = await database;
    final result = await db.query(
      'notes',
      where: 'date = ?',
      whereArgs: [date],
    );
    if (result.isEmpty) return null;
    return DailyNote.fromMap(result.first);
  }

  Future<void> saveNote(String date, String text) async {
    final db = await database;
    final existing = await db.query(
      'notes',
      where: 'date = ?',
      whereArgs: [date],
    );

    if (existing.isEmpty) {
      await db.insert('notes', {'date': date, 'text': text});
    } else {
      await db.update(
        'notes',
        {'text': text},
        where: 'date = ?',
        whereArgs: [date],
      );
    }
  }

  // ─── Data Management ───

  Future<void> resetAllData() async {
    final db = await database;
    await db.delete('completions');
    await db.delete('notes');
    await db.delete('habits');

    for (final habit in DefaultHabits.all) {
      await db.insert('habits', habit.toMap());
    }
  }

  Future<Map<String, dynamic>> exportData() async {
    final db = await database;
    final habits = await db.query('habits');
    final completions = await db.query('completions');
    final notes = await db.query('notes');

    return {
      'habits': habits,
      'completions': completions,
      'notes': notes,
      'exportDate': DateTime.now().toIso8601String(),
    };
  }
}
