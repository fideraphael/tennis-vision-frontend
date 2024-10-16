import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_camera/flutter_camera.dart';


class CameraPage extends StatefulWidget {
  const CameraPage({Key? key}) : super(key: key);

  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera'),
      ),
      body: FlutterCamera(
        color: Colors.amber,
        onImageCaptured: (value) {
          final path = value.path;
          print("::::::::::::::::::::::::::::::::: $path");
          if (path.contains('.jpg')) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  content: Image.file(File(path)),
                );
              },
            );
          }
        },
        onVideoRecorded: (value) {
          final path = value.path;
          print('::::::::::::::::::::::::;; dkdkkd $path\n\n\n\n');
          // Show video preview .mp4
          double serveScore = 85.0;
          double velocity = 120.5;

          // Create the Attempt instance
          final newAttempt = Attempt(
            id: 1, // Example ID
            sessionId: 1, // Example session ID
            attemptNumber: 1, // Example attempt number
            fullReport: ['Great serve!', 'Good follow-through.'],
            immediateFeedback: 'Well done!',
            serveScore: serveScore,
            velocity: velocity,
            isValidServe: true,
            releaseFrameValid: true,
            loadFrameValid: true,
            cockingFrameValid: true,
            contactFrameValid: true,
          );

          // Navigate to FeedbackPage with serveScore, velocity, or the entire Attempt
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => FeedbackPage(
                attemptId: newAttempt.id,
                serveScore: newAttempt.serveScore,
                velocity: newAttempt.velocity,
              ),
            ),
          );
        },
      ),
    );
  }
}
