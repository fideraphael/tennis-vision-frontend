class Session {
  final int id;
  final String sessionReview;
  final int averageServeScore;
  final int averageVelocity;

  Session({
    required this.id,
    required this.sessionReview,
    required this.averageServeScore,
    required this.averageVelocity,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_review': sessionReview,
      'average_serve_score': averageServeScore,
      'average_velocity': averageVelocity,
    };
  }

  static Session fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'],
      sessionReview: map['session_review'],
      averageServeScore: map['average_serve_score'],
      averageVelocity: map['average_velocity'],
    );
  }
}
