import 'package:flutter/material.dart';
import 'score.dart' as score;
import 'attempts.dart';

class Session extends StatelessWidget {
  final String sessionName;
  final String sessionDate;
  final double progressValue;
  final double width;
  final double height;

  const Session({
    Key? key,
    required this.sessionName,
    required this.sessionDate,
    required this.progressValue,
    required this.width,
    required this.height,
  }) : super(key: key);

  @override
    Widget build(BuildContext context) {
      return GestureDetector(
        onTap: () {
          // Navigate to AttemptsPage when the session is tapped
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AttemptsPage(
                allServeScores: [
                  [5.0, 6.2, 4.8, 7.1]
                ],
                allVelocities: [
                  [120, 130, 125, 140]
                ],
              ),
            ),
          );
        },
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        sessionName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        sessionDate,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Colors.white,
                  width: height * 0.8,
                  height: height * 0.8,
                  child: score.ProgressIndicator(
                    progress: progressValue,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }