import 'package:flutter/material.dart';
import 'score.dart' as score;

class Session extends StatelessWidget {
  final String sessionName;
  final String sessionDate;
  final double? averageServeScore; // Nullable type for average serve score
  final double? averageVelocity; // Nullable type for average velocity
  final double maxWidth;
  final double maxHeight;
  final VoidCallback onTap;

  const Session({
    Key? key,
    required this.sessionName,
    required this.sessionDate,
    this.averageServeScore, // Make it nullable
    this.averageVelocity, // Make it nullable
    required this.maxWidth,
    required this.maxHeight,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double sessionWidth = maxWidth;
    final double sessionHeight = maxHeight * 0.15; // Adjustable height

    // Calculate progress values; ensure they are between 0 and 1
    double serveProgress = (averageServeScore ?? 0) / 10; // Assuming max score is 10
    double velocityProgress = (averageVelocity ?? 0) / 200; // Assuming max velocity is 200 km/h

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
              // Show Progress Indicators conditionally
              if (averageServeScore != null && averageServeScore != 0)
                _buildProgressIndicator(serveProgress, sessionHeight, 'Avg. Score'),
              if (averageVelocity != null && averageVelocity != 0)
                _buildProgressIndicator(velocityProgress, sessionHeight, 'Avg. Velocity'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(double progressValue, double sessionHeight, String label) {
    return Container(
      width: sessionHeight * 0.8, // Adjust width based on height for responsiveness
      height: sessionHeight * 0.8, // Maintain a square-like progress indicator
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label), // Label for clarity
          score.ProgressIndicator(
            progress: progressValue.clamp(0.0, 1.0), // Clamp the value to ensure it's between 0 and 1
          ),
        ],
      ),
    );
  }
}
