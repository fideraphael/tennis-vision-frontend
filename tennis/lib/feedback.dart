import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter_tts/flutter_tts.dart'; // 导入 FlutterTts
import 'services/db_helper.dart';
import 'full_report.dart';
import 'models/attempt.dart';

class FeedbackPage extends StatefulWidget {
  final int attemptNumber;
  final int sessionId;

  const FeedbackPage({
    Key? key,
    required this.attemptNumber,
    required this.sessionId,
  }) : super(key: key);

  @override
  _FeedbackPageState createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  Attempt? attempt; // To hold the fetched attempt data
  bool isLoading = true;

  final FlutterTts flutterTts = FlutterTts();
  bool _isSpeaking = false; // Track whether the TTS is speaking or not

  @override
  void initState() {
    super.initState();
    _loadAttemptData();
  }

  // Function to load attempt data from the database
  Future<void> _loadAttemptData() async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> result = await db.query(
      'attempts',
      where: 'session_id = ? AND attempt = ?',
      whereArgs: [widget.sessionId, widget.attemptNumber],
    );

    if (result.isNotEmpty) {
      setState(() {
        attempt = Attempt.fromMap(result.first);
        isLoading = false;
      });
    } else {
      // Handle if no attempt is found
      setState(() {
        isLoading = false;
      });
    }
  }

  // Function to trigger TTS for the feedback text
  Future<void> _speak(String text) async {
    if (_isSpeaking) {
      await flutterTts.stop();
      setState(() {
        _isSpeaking = false;
      });
    } else {
      await flutterTts.setLanguage("en-US");
      await flutterTts.setPitch(0.75);
      await flutterTts.setSpeechRate(1.0);
      await flutterTts.setVolume(1.0);
      await flutterTts.speak(text);
      setState(() {
        _isSpeaking = true;
      });

      // Check if TTS has finished speaking and update the state
      flutterTts.setCompletionHandler(() {
        setState(() {
          _isSpeaking = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback', style: TextStyle(color: Colors.black)),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator()) // Show loading indicator
          : attempt != null
              ? SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 250,
                            color: Colors.green[200],
                            child: Image.asset(
                              'assets/good.png',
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
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ScoreIndicator(
                                  title: 'Serve Score',
                                  value:
                                      attempt!.serveScore.toStringAsFixed(1), // Show score with 1 decimal
                                ),
                                ScoreIndicator(
                                  title: 'Ball Speed',
                                  value:
                                      '${attempt!.velocity.toStringAsFixed(1)} km/h', // Show speed with unit
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              'Detailed Breakdown',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              attempt!.immediateFeedback,
                              textAlign: TextAlign.justify,
                            ),
                            const SizedBox(height: 24),

                            // TTS Button to listen to immediate feedback
                            ElevatedButton(
                              onPressed: () {
                                _speak(attempt!.immediateFeedback); // Speak the feedback text
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                              ),
                              child: Text(_isSpeaking ? 'Stop' : 'Listen!'),
                            ),
                            const SizedBox(height: 16),

                            ElevatedButton(
                              onPressed: () {
                                // Navigate to Full Report Page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => FullReportPage(
                                      attemptNumber: widget.attemptNumber,
                                      sessionId: widget.sessionId,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                              ),
                              child: const Text('See Full Report'),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              : const Center(
                  child: Text('Attempt not found'),
                ), // Show message if attempt not found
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
