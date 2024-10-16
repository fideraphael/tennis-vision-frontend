import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'feedback.dart';
import 'camera.dart';
import 'models/attempt.dart';

class AttemptsPage extends StatefulWidget {
  final List<List<double>> allServeScores;
  final List<List<double>> allVelocities;

  const AttemptsPage({
    Key? key,
    required this.allServeScores,
    required this.allVelocities,
  }) : super(key: key);

  @override
  _AttemptsPageState createState() => _AttemptsPageState();
}

class _AttemptsPageState extends State<AttemptsPage> {
  List<double> currentServeScores = [];
  List<double> currentVelocities = [];
  int currentAttemptIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.allServeScores.isNotEmpty) {
      currentServeScores = widget.allServeScores[0];
      currentVelocities = widget.allVelocities[0];
    }
  }

  // Count the number of attempts based on the number of data points in the first list
  int get numberOfAttempts => currentServeScores.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attempts"),
      ),
      backgroundColor: Colors.blueGrey[900],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildGraph(currentServeScores, "Serve Score"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildGraph(currentVelocities, "Velocity"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.lightGreen[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  "Review your attempts and adjust accordingly",
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              flex: 4,
              child: ListView.builder(
                itemCount: numberOfAttempts,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        currentAttemptIndex = index;
                        currentServeScores = widget.allServeScores[0];
                        currentVelocities = widget.allVelocities[0];
                      });

                      // Navigate to FeedbackPage on tap with data specific to each attempt
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FeedbackPage(
                            attemptId: index,
                            serveScore: widget.allServeScores[0][index],  // Pass specific score
                            velocity: widget.allVelocities[0][index],  // Pass specific velocity
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.lightGreen[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Attempt ${index + 1}',
                          style: const TextStyle(fontSize: 18, color: Colors.black),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'cameraButtonInAttempts',
        onPressed: () {
          // Navigate to CameraPage
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => const CameraPage()));
        },
        child: Icon(Icons.camera_alt),
        tooltip: 'Go to Camera',
      ),
    );
  }

  // Function to build a simple line chart
  Widget _buildGraph(List<double> data, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Title with white color
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white, // Make text white
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: LineChart(
            LineChartData(
              lineBarsData: [
                LineChartBarData(
                  spots: data
                      .asMap()
                      .entries
                      .map((e) => FlSpot(e.key.toDouble(), e.value))
                      .toList(),
                  isCurved: true,
                  gradient: const LinearGradient(
                    colors: [Colors.lightGreen, Colors.green],
                  ),
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 6,
                        color: Colors.white,
                        strokeWidth: 2,
                        strokeColor: Colors.green,
                      );
                    },
                  ),
                ),
              ],
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(show: false),
            ),
          ),
        ),
      ],
    );
  }
}
