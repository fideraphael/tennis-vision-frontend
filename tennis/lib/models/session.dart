import 'package:sqflite/sqflite.dart';
import '../services/db_helper.dart'; // Import your DatabaseHelper class

class Session {
  final int? id; // Nullable id
  final String sessionReview;
  final double? averageServeScore; // Changed to double
  final double? averageVelocity; // Changed to double

  Session({
    this.id, // id is nullable for new records
    required this.sessionReview,
    this.averageServeScore, // Keep as nullable
    this.averageVelocity, // Keep as nullable
  });

  String get review => sessionReview;
  double? get avgVelocity => averageVelocity;
  double? get avgServeScore => averageServeScore;

  // Convert a Session object into a Map (for inserting into SQLite)
  Map<String, dynamic> toMap() {
    var map = {
      'session_review': sessionReview,
      'average_serve_score': averageServeScore,
      'average_velocity': averageVelocity,
    };

    if (id != null && id != 0) {
      // Only include the 'id' when updating an existing record
      map['id'] = id!;
    }

    return map;
  }

  // Convert a Map from SQLite to a Session object
  static Session fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'],
      sessionReview: map['session_review'],
      averageServeScore: map['average_serve_score']?.toDouble(), // Ensure this is a double
      averageVelocity: map['average_velocity']?.toDouble(), // Ensure this is a double
    );
  }

  // Fetch all sessions from the database
  static Future<List<Session>> fetchAll() async {
    final db = await DatabaseHelper().database;
    final List<Map<String, dynamic>> maps = await db.query('sessions');

    return List.generate(maps.length, (i) {
      return Session.fromMap(maps[i]);
    });
  }

  // Insert a new session into the database, or update an existing one
  Future<void> save() async {
    final db = await DatabaseHelper().database;

    if (id == null || id == 0) {
      // Insert new record (let SQLite handle id auto-increment)
      await db.insert('sessions', toMap());
    } else {
      // Update existing record
      await db.update('sessions', toMap(), where: 'id = ?', whereArgs: [id]);
    }
  }
}
