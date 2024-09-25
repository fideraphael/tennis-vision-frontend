import 'package:flutter/material.dart';
import 'score.dart' as score;
import 'sessions.dart';

class SessionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Define uniform width and height for sessions
    final double sessionWidth = screenWidth * 0.9;
    final double sessionHeight = screenHeight * 0.1244; // You can adjust this value

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: screenWidth,
            height: screenHeight,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(color: Color(0xFFD0E4C0)),
            child: Stack(
              children: [
                // Status bar
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    width: screenWidth,
                    height: screenHeight * 0.05,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    ),
                  ),
                ),
                // Session 1
                Positioned(
                  left: screenWidth * 0.05,
                  top: screenHeight * 0.12,
                  child: Session(
                    sessionName: 'Session 1',
                    sessionDate: '28/08/2024 - 6:31',
                    progressValue: 0.886,
                    width: sessionWidth, // Use the variable here
                    height: sessionHeight, // Use the variable here
                  ),
                ),
                // Session 2
                Positioned(
                  left: screenWidth * 0.05,
                  top: screenHeight * 0.30, // Adjust the position if needed
                  child: Session(
                    sessionName: 'Session 2',
                    sessionDate: '28/08/2024 - 5:44',
                    progressValue: 0.561,
                    width: sessionWidth, // Use the variable here
                    height: sessionHeight, // Use the variable here
                  ),
                ),
                // Session 3
                Positioned(
                  left: screenWidth * 0.05,
                  top: screenHeight * 0.48, // Adjust the position if needed
                  child: Session(
                    sessionName: 'Session 3',
                    sessionDate: '28/08/2024 - 6:10',
                    progressValue: 0.494,
                    width: sessionWidth, // Use the variable here
                    height: sessionHeight, // Use the variable here
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
