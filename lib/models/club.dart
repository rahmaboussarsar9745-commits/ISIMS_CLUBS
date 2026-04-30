class Club {
  final int? id;
  final String name;
  final String category;
  final String emoji;
  final int memberCount;
  final int colorValue;

  Club({
    this.id,
    required this.name,
    required this.category,
    required this.emoji,
    required this.memberCount,
    required this.colorValue,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'emoji': emoji,
      'memberCount': memberCount,
      'colorValue': colorValue,
    };
  }

  factory Club.fromMap(Map<String, dynamic> map) {
    return Club(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      emoji: map['emoji'],
      memberCount: map['memberCount'],
      colorValue: map['colorValue'],
    );
  }
}