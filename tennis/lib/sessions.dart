import 'package:flutter/material.dart';
import 'score.dart' as score;

class Session extends StatelessWidget {
  final String sessionName;
  final String sessionDate;
  final double progressValue;
  final double maxWidth;
  final double maxHeight;
  final VoidCallback onTap;

  const Session({
    Key? key,
    required this.sessionName,
    required this.sessionDate,
    required this.progressValue,
    required this.maxWidth,
    required this.maxHeight,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double sessionWidth = maxWidth;
    final double sessionHeight = maxHeight * 0.15; // Adjustable height

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: sessionWidth,
        height: sessionHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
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
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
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
              // ProgressIndicator Container
              Container(
                width: sessionHeight * 0.8, // Adjust width based on height for responsiveness
                height: sessionHeight * 0.8, // Maintain a square-like progress indicator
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
