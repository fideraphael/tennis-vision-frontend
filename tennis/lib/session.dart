import 'package:flutter/material.dart';
import 'score.dart' as score;
import 'sessions.dart';
import 'session_form.dart';
import 'attempts.dart';

class SessionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sessions'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: const Color(0xFFD0E4C0), // Light green background
              padding: const EdgeInsets.all(16.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        Session(
                          sessionName: 'Session 1',
                          sessionDate: '28/08/2024 - 6:31',
                          progressValue: 0.886,
                          maxWidth: constraints.maxWidth,
                          maxHeight: constraints.maxHeight,
                          onTap: () => _navigateToAttempts(context),
                        ),
                        const SizedBox(height: 20),
                        Session(
                          sessionName: 'Session 2',
                          sessionDate: '28/08/2024 - 5:44',
                          progressValue: 0.561,
                          maxWidth: constraints.maxWidth,
                          maxHeight: constraints.maxHeight,
                          onTap: () => _navigateToAttempts(context),
                        ),
                        const SizedBox(height: 20),
                        Session(
                          sessionName: 'Session 3',
                          sessionDate: '28/08/2024 - 6:10',
                          progressValue: 0.494,
                          maxWidth: constraints.maxWidth,
                          maxHeight: constraints.maxHeight,
                          onTap: () => _navigateToAttempts(context),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            color: const Color(0xFFD0E4C0),
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () async {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SessionForm()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff505446),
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

  void _navigateToAttempts(BuildContext context) {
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
  }
}