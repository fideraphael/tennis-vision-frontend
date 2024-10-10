import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/session.dart';
import '../models/attempt.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'sessions_attempts.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_review TEXT,
        average_serve_score INTEGER,
        average_velocity INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE attempts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_id INTEGER,
        attempt INTEGER,
        full_report TEXT,
        immediate_feedback TEXT,
        serve_score REAL,
        velocity REAL,
        is_valid_serve INTEGER,
        release_frame_valid INTEGER,
        load_frame_valid INTEGER,
        cocking_frame_valid INTEGER,
        contact_frame_valid INTEGER,
        FOREIGN KEY(session_id) REFERENCES sessions(id)
      )
    ''');
  }

  // Insert a new session
  Future<int> insertSession(Session session) async {
    final db = await database;
    return await db.insert('sessions', session.toMap());
  }

  // Insert a new attempt with an incremented attempt number
  Future<int> insertAttempt(Attempt attempt) async {
    final db = await database;

    // Get the current count of attempts for the session
    final countResult = await db.rawQuery(
        'SELECT COUNT(*) FROM attempts WHERE session_id = ?', [attempt.sessionId]);

    // The new attempt number for this session
    int attemptNumber = Sqflite.firstIntValue(countResult)! + 1;

    // Insert the new attempt with the incremented attempt number
    return await db.insert('attempts', attempt.toMap()..['attempt'] = attemptNumber);
  }

  // Get attempts by session ID
  Future<List<Attempt>> getAttemptsBySession(int sessionId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'attempts',
      where: 'session_id = ?',
      whereArgs: [sessionId],
    );

    return List.generate(maps.length, (i) {
      return Attempt.fromMap(maps[i]);
    });
  }
  // Get all sessions
  Future<List<Session>> getSessions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('sessions');

    return List.generate(maps.length, (i) {
      return Session.fromMap(maps[i]);
    });
  }
}