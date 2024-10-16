import 'package:flutter/material.dart';
import '../models/attempt.dart'; // Import your Attempt model

class FullReportPage extends StatelessWidget {
  final int attemptNumber;
  final int sessionId;

  const FullReportPage({
    Key? key,
    required this.attemptNumber,
    required this.sessionId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Full Report'),
      ),
      body: FutureBuilder<List<Attempt>>(
        future: Attempt.fetchBySession(sessionId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No reports found.'));
          }

          // Find the specific attempt using the attempt number
          final attempt = snapshot.data!.firstWhere(
                (a) => a.attemptNumber == attemptNumber,
            orElse: () => Attempt(
              id: 0, // Provide a default value
              sessionId: sessionId,
              attemptNumber: attemptNumber,
              fullReport: [],
              immediateFeedback: 'No feedback available',
              serveScore: 0.0,
              velocity: 0.0,
              isValidServe: false,
              releaseFrameValid: false,
              loadFrameValid: false,
              cockingFrameValid: false,
              contactFrameValid: false,
            ),
          );

          // Display an error message if the attempt is not found
          if (attempt.fullReport.isEmpty) {
            return const Center(child: Text('Attempt not found.'));
          }

          return Container(
            width: screenWidth,
            height: screenHeight,
            decoration: const BoxDecoration(color: Color(0xFF314D65)),
            child: Column(
              children: [
                // Image at the top with rounded corners
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    width: screenWidth * 0.9,
                    height: screenHeight * 0.3,
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: NetworkImage("https://via.placeholder.com/346x212"),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                // Display the full report
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
                  child: Text(
                    'Full Report:\n${attempt.fullReport.join('\n')}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Display immediate feedback
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Immediate Feedback:\n${attempt.immediateFeedback}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

