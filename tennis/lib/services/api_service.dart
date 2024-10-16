import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'http://152.67.110.157:5000'; // Replace with your server URL if deployed

  Future<void> startSession() async {
    final url = Uri.parse('$_baseUrl/start');

    final response = await http.get(url);

    // Check if the response is successful
    if (response.statusCode == 200) {
      print('Session started successfully');
    } else {
      throw Exception('Failed to start session');
    }
  }

  Future<Map<String, dynamic>> sendServeData(File videoFile) async {
    // Start the session
    final startResponse = await http.get(Uri.parse('$_baseUrl/start'));
    if (startResponse.statusCode != 200) {
      throw Exception('Failed to start session: ${startResponse.statusCode}');
    }

    final url = Uri.parse('$_baseUrl/analyse');
    var request = http.MultipartRequest('POST', url);

    // Attach the video file to the request
    request.files.add(await http.MultipartFile.fromPath('file', videoFile.path));

    // Send the request and wait for a response
    final response = await request.send();

    // Check if the response is successful
    if (response.statusCode == 200) {
      // Decode the JSON response from the backend
      final responseBody = await response.stream.bytesToString();
      return jsonDecode(responseBody);
    } else {
      print('Error: ${response.statusCode} ${await response.stream.bytesToString()}');
      throw Exception('Failed to send serve data: ${response.statusCode}');
    }
  }
}
