class ClubEvent {
  final int? id;
  final String title;
  final String date;
  final String location;
  final int clubId;

  ClubEvent({
    this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.clubId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'location': location,
      'clubId': clubId,
    };
  }

  factory ClubEvent.fromMap(Map<String, dynamic> map) {
    return ClubEvent(
      id: map['id'],
      title: map['title'],
      date: map['date'],
      location: map['location'],
      clubId: map['clubId'],
    );
  }
}