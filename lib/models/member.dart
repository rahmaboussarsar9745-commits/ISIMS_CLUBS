class Member {
  final int? id;
  final String name;
  final String role;
  final int clubId;

  Member({
    this.id,
    required this.name,
    required this.role,
    required this.clubId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'clubId': clubId,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'],
      name: map['name'],
      role: map['role'],
      clubId: map['clubId'],
    );
  }
}