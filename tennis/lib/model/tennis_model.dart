import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> startSession() async {
  var url = Uri.parse('http://152.67.110.157:5000/start');

  var response = await http.get(url);

  if (response.statusCode == 200) {
    print("Session started successfully");
  } else {
    print("Failed to start session: ${response.statusCode}");
  }
}

Future<TennisData> fetchTennisData(String filepath) async {
  final response = await http.get(
    Uri.parse('http://127.0.0.1:5000/analysis/$filepath'),
  );

  if (response.statusCode == 200) {
    return TennisData.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load tennis data');
  }
}

class TennisData {
  final List<String> fullReport;
  final String immediateFeedback;
  final double serveScore;
  final double velocity;
  final bool isValidServe;
  final bool releaseFrameValid;
  final bool loadFrameValid;
  final bool cockingFrameValid;
  final bool contactFrameValid;

  TennisData({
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

  factory TennisData.fromJson(Map<String, dynamic> json) {
    return TennisData(
      fullReport: List<String>.from(json['full_report']),
      immediateFeedback: json['immediate_feedback'],
      serveScore: json['serve_score'],
      velocity: json['Velocity'],
      isValidServe: json['is_valid_serve'],
      releaseFrameValid: json['release_frame_valid'],
      loadFrameValid: json['load_frame_valid'],
      cockingFrameValid: json['cocking_frame_valid'],
      contactFrameValid: json['contact_frame_valid'],
    );
  }
}
