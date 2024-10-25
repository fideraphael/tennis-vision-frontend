import 'package:flutter/material.dart';
import '../models/session.dart'; // Ensure you import your Session model
import '../services/db_helper.dart'; // Ensure you import your DatabaseHelper

class SessionReviewPage extends StatefulWidget {
  final int sessionId; // The session ID passed to this page

  const SessionReviewPage({Key? key, required this.sessionId}) : super(key: key);

  @override
  _SessionReviewPageState createState() => _SessionReviewPageState();
}

class _SessionReviewPageState extends State<SessionReviewPage> {
  late Future<Map<String, dynamic>?> _sessionFuture; // Future to hold the fetched session

  @override
  void initState() {
    super.initState();
    _loadSession(); // Load the session when the widget initializes
  }

  void _loadSession() {
    setState(() {
      // Fetch session by ID
      _sessionFuture = DatabaseHelper().getSessionById(widget.sessionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Session Review for Session ${widget.sessionId}'),
      ),
      backgroundColor: Colors.blueGrey[900], // Matching background color
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _sessionFuture, // The future to wait for
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text('Error loading session'));
          } else if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Session not found'));
          } else {
            final sessionData = snapshot.data!;
            return SingleChildScrollView( // Make content scrollable
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Session Review:',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          sessionData['session_review'] ?? "No review available",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Average Serve Score:',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          sessionData['average_serve_score']?.toStringAsFixed(2) ?? "N/A",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          'Average Velocity:',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          sessionData['average_velocity']?.toStringAsFixed(2) ?? "N/A",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
