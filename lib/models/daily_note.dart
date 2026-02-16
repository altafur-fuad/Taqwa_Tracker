class DailyNote {
  final int? id;
  final String date; // yyyy-MM-dd
  final String text;

  DailyNote({
    this.id,
    required this.date,
    required this.text,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'text': text,
    };
  }

  factory DailyNote.fromMap(Map<String, dynamic> map) {
    return DailyNote(
      id: map['id'] as int?,
      date: map['date'] as String,
      text: map['text'] as String,
    );
  }
}
