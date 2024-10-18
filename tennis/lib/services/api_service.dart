import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'http://152.67.110.157:5000';

  Future<String> startSession() async {
    final url = Uri.parse('$_baseUrl/start');

    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 201) {
      final jsonResponse = jsonDecode(response.body);
      return jsonResponse['session_id'];
    } else {
      throw Exception('Failed to start session');
    }
  }

  Future<Map<String, dynamic>> endSession(String sessionUUID) async {
    final url = Uri.parse('$_baseUrl/end/$sessionUUID');
    final response = await http.post(url);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      // Return the desired values
      return {
        'session_review': jsonResponse['session_review'], // Return the session review
        'average_score': jsonResponse['average_score'], // Return the average serve score
        'average_velocity': jsonResponse['average_velocity'], // Return the average velocity
      };
    } else {
      throw Exception('Failed to end session');
    }
  }

  // Updated method to accept a File for video and a sessionUUID
  Future<Map<String, dynamic>> sendServeData(File videoFile, String sessionUUID) async {
    final url = Uri.parse('$_baseUrl/analyse/$sessionUUID');
    var request = http.MultipartRequest('POST', url);

    // Attach the video file
    request.files.add(await http.MultipartFile.fromPath('file', videoFile.path));

    final response = await request.send();

    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      return jsonDecode(responseBody);
    } else {
      throw Exception('Failed to send serve data: ${response.statusCode}');
    }
  }
}
