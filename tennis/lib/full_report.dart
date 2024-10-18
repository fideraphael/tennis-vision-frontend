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

          // Find the specific attempt using sessionId and attemptNumber
          final attempt = snapshot.data!.firstWhere(
                (a) => a.sessionId == sessionId && a.attemptNumber == attemptNumber,
            orElse: () => Attempt(
              id: 0,
              sessionId: sessionId,
              attemptNumber: attemptNumber,
              fullReport: '',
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

          // Split the fullReport string by ";"
          final fullReportList = attempt.fullReport.split(';');

          // List of image paths corresponding to the fullReport items
          final imagePaths = [
            'assets/Release/release1.png',
            'assets/Release/release2.png',
            'assets/Cocking/cocking1.png',
            'assets/Cocking/cocking2.png',
            'assets/Cocking/cocking3.png',
            'assets/Cocking/cocking4.png',
            'assets/Loading/loading1.png',
            'assets/Loading/loading2.png',
            'assets/Loading/loading3.png',
            'assets/Loading/loading4.png',
            'assets/Contact/contact1.png',
            'assets/Contact/contact2.png',
            'assets/Contact/contact3.png',
            'assets/Contact/contact4.png',
          ];

          return Container(
            width: screenWidth,
            decoration: const BoxDecoration(color: Color(0xFF314D65)),
            child: ListView(
              children: [
                // Image at the top with rounded corners
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    width: screenWidth * 0.9,
                    height: 200, // Adjust height as necessary
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/Release/release2.png'),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                // Display the full report as a list of strings with alternating images
                for (var i = 0; i < fullReportList.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Alternate image and text based on the index (even or odd)
                        if (i % 2 == 0) ...[
                          // Image first
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(imagePaths[i % imagePaths.length]), // Loop through images
                                fit: BoxFit.cover,
                              ),
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                            ),
                          ),
                          const SizedBox(width: 10), // Space between image and text

                          // Text next
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                fullReportList[i].trim(), // Ensure no extra whitespace
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          // Text first
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                fullReportList[i].trim(), // Ensure no extra whitespace
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10), // Space between text and image

                          // Image next
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(imagePaths[i % imagePaths.length]), // Loop through images
                                fit: BoxFit.cover,
                              ),
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                            ),
                          ),
                        ],
                      ],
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
