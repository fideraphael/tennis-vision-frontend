import 'package:flutter/material.dart';
import 'score.dart' as score;
import 'sessions.dart';

class SessionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: screenWidth,
            height: screenHeight * 0.9,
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12:30',
                            style: TextStyle(
                              color: Color(0xFF170E2B),
                              fontSize: screenWidth * 0.04,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.signal_cellular_alt, size: screenWidth * 0.05),
                              SizedBox(width: 6),
                              Icon(Icons.battery_full, size: screenWidth * 0.04),
                            ],
                          ),
                        ],
                      ),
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
                    width: screenWidth * 0.9,
                    height: screenHeight * 0.2,
                  ),
                ),
                // Session 2
                Positioned(
                  left: screenWidth * 0.05,
                  top: screenHeight * 0.35,
                  child: Session(
                    sessionName: 'Session 2',
                    sessionDate: '28/08/2024 - 5:44',
                    progressValue: 0.561,
                    width: screenWidth * 0.9,
                    height: screenHeight * 0.2,
                  ),
                ),
                // Session 3
                Positioned(
                  left: screenWidth * 0.05,
                  top: screenHeight * 0.6,
                  child: Session(
                    sessionName: 'Session 3',
                    sessionDate: '28/08/2024 - 6:10',
                    progressValue: 0.231,
                    width: screenWidth * 0.9,
                    height: screenHeight * 0.2,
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