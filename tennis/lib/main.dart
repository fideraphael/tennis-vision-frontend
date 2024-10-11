import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'camera.dart';
import 'feedback.dart';
import 'session.dart';
import 'drawer.dart';
import 'full_report.dart';
import 'package:serious_python/serious_python.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await SeriousPython.run("app/app.zip", appFileName: "endpoint/endpoint.py");
  } catch (e) {
    print("SeriousPython error: $e");
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: Text(
          'Tennis App',
          style: TextStyle(fontSize: 24),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'cameraButton',
            onPressed: () {
              // Navigate to CameraPage
              Navigator.push(
                  context, CupertinoPageRoute(builder: (context) => const CameraPage()));
            },
            child: Icon(Icons.camera_alt),
            tooltip: 'Go to Camera',
          ),
          // SizedBox(height: 10),
          // FloatingActionButton(
          //   heroTag: 'feedbackButton',
          //   onPressed: () {
          //     // Navigate to FeedbackPage
          //     Navigator.push(
          //         context, MaterialPageRoute(builder: (context) => const FeedbackPage()));
          //   },
          //   child: Icon(Icons.feedback),
          //   tooltip: 'Go to Feedback',
          // ),
          SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'sessionButton',
            onPressed: () {
              // Navigate to SessionPage
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => SessionPage()));
            },
            child: Icon(Icons.alarm_rounded),
            tooltip: 'Go to Sessions',
          ),
          SizedBox(height: 10),
            FloatingActionButton(
              heroTag: 'fullReportButton',
              onPressed: () {
                // Navigate to Full Report Page
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => FullReportPage()));
              },
              child: Icon(Icons.area_chart),
              tooltip: 'Go to full report',
            ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
