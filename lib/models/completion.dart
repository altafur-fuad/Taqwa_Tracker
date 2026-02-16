class Completion {
  final int? id;
  final int habitId;
  final String date; // yyyy-MM-dd
  final bool completed;

  Completion({
    this.id,
    required this.habitId,
    required this.date,
    required this.completed,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'habit_id': habitId,
      'date': date,
      'completed': completed ? 1 : 0,
    };
  }

  factory Completion.fromMap(Map<String, dynamic> map) {
    return Completion(
      id: map['id'] as int?,
      habitId: map['habit_id'] as int,
      date: map['date'] as String,
      completed: (map['completed'] as int) == 1,
    );
  }
}
