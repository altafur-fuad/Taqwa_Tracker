class Habit {
  final int? id;
  final String name;
  final String category;
  final int displayOrder;
  final bool isActive;

  Habit({
    this.id,
    required this.name,
    required this.category,
    required this.displayOrder,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'display_order': displayOrder,
      'is_active': isActive ? 1 : 0,
    };
  }

  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      id: map['id'] as int?,
      name: map['name'] as String,
      category: map['category'] as String,
      displayOrder: map['display_order'] as int,
      isActive: (map['is_active'] as int) == 1,
    );
  }

  Habit copyWith({
    int? id,
    String? name,
    String? category,
    int? displayOrder,
    bool? isActive,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      displayOrder: displayOrder ?? this.displayOrder,
      isActive: isActive ?? this.isActive,
    );
  }
}
