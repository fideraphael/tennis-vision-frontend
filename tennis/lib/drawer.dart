import 'package:flutter/material.dart';

import 'main.dart';
import 'camera.dart';
import 'feedback.dart';
import 'session.dart';
import 'full_report.dart';
import 'attempts.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Ink(
            color: Colors.white,
            child: const ListTile(
              title: Text(''),
            ),
          ),
          ListTile(
            title: const Text('Homepage'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MyHomePage()),
              );
            },
          ),
          ListTile(
            title: const Text('Camera'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CameraPage()),
              );
            },
          ),
          ListTile(
            title: const Text('Feedback'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const FeedbackPage()),
              );
            },
          ),
          ListTile(
            title: const Text('Sessions'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SessionPage()),
              );
            }
          ),
          ListTile(
             title: const Text('Full Report'),
             onTap: () {
               Navigator.pushReplacement(
                 context,
                 MaterialPageRoute(builder: (context) => FullReportPage()),
               );
             }
          ),
          ListTile(
              title: Text('Attempts'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AttemptsPage(
                      allServeScores: [
                        [5.0, 6.2, 4.8, 7.1],
                        [4.5, 5.0, 6.0, 6.5],
                        [6.1, 6.5, 5.8, 7.0],
                      ],
                      allVelocities: [
                        [120, 130, 125, 140],
                        [115, 118, 122, 130],
                        [130, 135, 140, 145],
                      ],
                      attempts: ['Attempt 1', 'Attempt 2', 'Attempt 3'],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}