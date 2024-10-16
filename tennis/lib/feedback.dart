import 'package:flutter/material.dart';
import 'full_report.dart';

class FeedbackPage extends StatefulWidget {
  final int attemptId;
  final double serveScore;
  final double velocity;

  const FeedbackPage({
    Key? key,
    required this.attemptId,
    required this.serveScore,
    required this.velocity,
  }) : super(key: key);

  @override
  _FeedbackPageState createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback', style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.green[200],
                  child: Image.network(
                    'https://via.placeholder.com/350x150',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    'Serve Score & Ball Speed',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ScoreIndicator(
                        title: 'Serve Score',
                        value: '${widget.serveScore.toStringAsFixed(1)}',  // Show score with 1 decimal
                      ),
                      ScoreIndicator(
                        title: 'Ball Speed',
                        value: '${widget.velocity.toStringAsFixed(1)} km/h',  // Show speed with unit
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Detailed Breakdown',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to Full Report Page
                      Navigator.push(
                        builder: (context) => FullReportPage(
                          attemptId: widget.attemptId,
                        ),
                      );
                    },
                    child: const Text('See Full Report'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ScoreIndicator extends StatelessWidget {
  final String title;
  final String value;

  const ScoreIndicator({
    required this.title,
    required this.value,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
