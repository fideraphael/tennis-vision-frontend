import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'http://152.67.110.157:5000/start'; // Replace with your server URL if deployed

  Future<Map<String, dynamic>> trackBall(String filePath) async {
    final url = Uri.parse('$_baseUrl/balltrack/$filePath');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to track ball');
    }
  }

  Future<Map<String, dynamic>> sendServeData(Map<String, dynamic> serveData) async {
    final url = Uri.parse('$_baseUrl/analyse_serve');

    // Send the POST request
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode(serveData),  // Convert the Dart map to JSON
    );

    // Check if the response is successful
    if (response.statusCode == 200) {
      return jsonDecode(response.body);  // Decode the JSON response from the backend
    } else {
      throw Exception('Failed to send serve data');
    }
  }
}
