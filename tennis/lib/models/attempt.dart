import '../services/db_helper.dart'; // Import your DatabaseHelper class

class Attempt {
  final int? id;
  final int sessionId;
  final int attemptNumber;
  final List<String> fullReport;
  final String immediateFeedback;
  final double serveScore;
  final double velocity;
  final bool isValidServe;
  final bool releaseFrameValid;
  final bool loadFrameValid;
  final bool cockingFrameValid;
  final bool contactFrameValid;

  Attempt({
    required this.id,
    required this.sessionId,
    required this.attemptNumber,
    required this.fullReport,
    required this.immediateFeedback,
    required this.serveScore,
    required this.velocity,
    required this.isValidServe,
    required this.releaseFrameValid,
    required this.loadFrameValid,
    required this.cockingFrameValid,
    required this.contactFrameValid,
  });

  int get number => attemptNumber;
  String get immediate_feedback => immediateFeedback;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_id': sessionId,
      'attempt': attemptNumber,
      'full_report': fullReport,
      'immediate_feedback': immediateFeedback,
      'serve_score': serveScore,
      'velocity': velocity,
      'is_valid_serve': isValidServe ? 1 : 0,
      'release_frame_valid': releaseFrameValid ? 1 : 0,
      'load_frame_valid': loadFrameValid ? 1 : 0,
      'cocking_frame_valid': cockingFrameValid ? 1 : 0,
      'contact_frame_valid': contactFrameValid ? 1 : 0,
    };
  }

  static Attempt fromMap(Map<String, dynamic> map) {
    return Attempt(
      id: map['id'],
      sessionId: map['session_id'],
      attemptNumber: map['attempt'],
      fullReport: map['full_report'],
      immediateFeedback: map['immediate_feedback'],
      serveScore: map['serve_score'],
      velocity: map['velocity'],
      isValidServe: map['is_valid_serve'] == 1,
      releaseFrameValid: map['release_frame_valid'] == 1,
      loadFrameValid: map['load_frame_valid'] == 1,
      cockingFrameValid: map['cocking_frame_valid'] == 1,
      contactFrameValid: map['contact_frame_valid'] == 1,
    );
  }
    // Method to fetch attempts by sessionId
  static Future<List<Attempt>> fetchBySession(int sessionId) async {
    final db = await DatabaseHelper().database;
    final List<Map<String, dynamic>> maps = await db.query(
      'attempts',
      where: 'session_id = ?',
      whereArgs: [sessionId],
    );

    return List.generate(maps.length, (i) {
      return Attempt.fromMap(maps[i]);
    });
  }
}
