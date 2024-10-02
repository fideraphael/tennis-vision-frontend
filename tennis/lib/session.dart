import 'package:flutter/material.dart';
import 'score.dart' as score;
import 'sessions.dart';
import 'session_form.dart';
import 'drawer.dart';

class SessionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Define uniform width and height for sessions
    final double sessionWidth = screenWidth * 0.9;
    final double sessionHeight = screenHeight * 0.13; // Adjustable

    return Scaffold(
      drawer: const AppDrawer(),
      body: Column(
        children: [
          // Status bar
          Container(
            width: screenWidth,
            height: screenHeight * 0.05,
            color: Colors.white,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
            ),
          ),
          Expanded(
            child: Container(
              color: const Color(0xFFD0E4C0), // Light green background
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Session 1
                    Session(
                      sessionName: 'Session 1',
                      sessionDate: '28/08/2024 - 6:31',
                      progressValue: 0.886,
                      width: sessionWidth, // Responsive width
                      height: sessionHeight, // Fixed height
                    ),
                    const SizedBox(height: 20), // Gap between sessions

                    // Session 2
                    Session(
                      sessionName: 'Session 2',
                      sessionDate: '28/08/2024 - 5:44',
                      progressValue: 0.561,
                      width: sessionWidth,
                      height: sessionHeight,
                    ),
                    const SizedBox(height: 20),

                    // Session 3
                    Session(
                      sessionName: 'Session 3',
                      sessionDate: '28/08/2024 - 6:10',
                      progressValue: 0.494,
                      width: sessionWidth,
                      height: sessionHeight,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Button at the bottom, without gap
          Container(
            color: const Color(0xFFD0E4C0), // Match session list background
            width: double.infinity, // Make sure it spans the width of the screen
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () async {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SessionForm()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff505446), // Darker button color
                shape: const StadiumBorder(),
                minimumSize: const Size(260, 50),
              ),
              child: const Text(
                "Add Session",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Quicksand',
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
