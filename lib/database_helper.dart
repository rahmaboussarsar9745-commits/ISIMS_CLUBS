import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'models/club.dart';
import 'models/member.dart';
import 'models/event.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _db;

  DatabaseHelper._init();

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'isims.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE clubs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            category TEXT,
            emoji TEXT,
            memberCount INTEGER,
            colorValue INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE members(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            role TEXT,
            clubId INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE events(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            date TEXT,
            location TEXT,
            clubId INTEGER
          )
        ''');

        await db.insert('clubs', {
          'name': 'Club Robotique ISIMS',
          'category': 'Technologie',
          'emoji': '🤖',
          'memberCount': 32,
          'colorValue': 0xFF6C5CE7,
        });

        await db.insert('clubs', {
          'name': 'AI & Data Science Club',
          'category': 'Intelligence Artificielle',
          'emoji': '🧠',
          'memberCount': 45,
          'colorValue': 0xFF00B894,
        });

        await db.insert('clubs', {
          'name': 'CyberSecurity ISIMS',
          'category': 'Sécurité',
          'emoji': '🔐',
          'memberCount': 28,
          'colorValue': 0xFF0984E3,
        });

        await db.insert('clubs', {
          'name': 'Web Development Club',
          'category': 'Développement Web',
          'emoji': '🌐',
          'memberCount': 50,
          'colorValue': 0xFF2D1B69,
        });

        await db.insert('clubs', {
          'name': 'Digital Arts & Design',
          'category': 'Design',
          'emoji': '🎨',
          'memberCount': 24,
          'colorValue': 0xFFE17055,
        });        // seed clubs
        await db.insert('clubs', {
          'name': 'Robotique',
          'category': 'Tech',
          'emoji': '🤖',
          'memberCount': 20,
          'colorValue': 0xFF6C5CE7,
        });

        await db.insert('clubs', {
          'name': 'IA',
          'category': 'AI',
          'emoji': '🧠',
          'memberCount': 30,
          'colorValue': 0xFF00B894,
        });
        await db.insert('members', {
          'name': 'Ahmed Ben Salem',
          'role': 'President',
          'clubId': 1,
        });

        await db.insert('members', {
          'name': 'Sara Trabelsi',
          'role': 'Vice President',
          'clubId': 2,
        });

        await db.insert('members', {
          'name': 'Youssef Hamdi',
          'role': 'Developer',
          'clubId': 4,
        });

        await db.insert('members', {
          'name': 'Aya Jebali',
          'role': 'Designer',
          'clubId': 5,
        });

        await db.insert('members', {
          'name': 'Omar Kallel',
          'role': 'Security Analyst',
          'clubId': 3,
        });

        await db.insert('members', {
          'name': 'Mariem Gharbi',
          'role': 'Member',
          'clubId': 2,
        });
        await db.insert('events', {
          'title': 'ISIMS Hackathon 2026',
          'date': '2026-05-18',
          'location': 'Amphi A - ISIMS',
          'clubId': 2,
        });

        await db.insert('events', {
          'title': 'Robotics Workshop Arduino',
          'date': '2026-05-25',
          'location': 'Lab Robotique',
          'clubId': 1,
        });

        await db.insert('events', {
          'title': 'Cybersecurity Awareness Day',
          'date': '2026-06-02',
          'location': 'Salle Conférence ISIMS',
          'clubId': 3,
        });

        await db.insert('events', {
          'title': 'Web Dev Bootcamp',
          'date': '2026-06-10',
          'location': 'Salle Info 3',
          'clubId': 4,
        });

        await db.insert('events', {
          'title': 'Design Exhibition ISIMS',
          'date': '2026-06-15',
          'location': 'Hall Principal',
          'clubId': 5,
        });
      },
    );

  }


  // CLUBS
  Future<List<Club>> getClubs() async {
    final dbClient = await db;
    final res = await dbClient.query('clubs');
    return res.map((e) => Club.fromMap(e)).toList();
  }

  Future<void> addClub(Club c) async {
    final dbClient = await db;
    await dbClient.insert('clubs', c.toMap());
  }

  Future<void> deleteClub(int id) async {
    final dbClient = await db;
    await dbClient.delete('clubs', where: 'id=?', whereArgs: [id]);
  }

  // MEMBERS
  Future<List<Member>> getMembers() async {
    final dbClient = await db;
    final res = await dbClient.query('members');
    return res.map((e) => Member.fromMap(e)).toList();
  }

  Future<void> addMember(Member m) async {
    final dbClient = await db;
    await dbClient.insert('members', m.toMap());
  }

  Future<void> deleteMember(int id) async {
    final dbClient = await db;
    await dbClient.delete('members', where: 'id=?', whereArgs: [id]);
  }

  // EVENTS
  Future<List<ClubEvent>> getEvents() async {
    final dbClient = await db;
    final res = await dbClient.query('events');
    return res.map((e) => ClubEvent.fromMap(e)).toList();
  }

  Future<void> addEvent(ClubEvent e) async {
    final dbClient = await db;
    await dbClient.insert('events', e.toMap());
  }

  Future<void> deleteEvent(int id) async {
    final dbClient = await db;
    await dbClient.delete('events', where: 'id=?', whereArgs: [id]);
  }
}