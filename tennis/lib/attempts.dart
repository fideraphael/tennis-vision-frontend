import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'feedback.dart';
import 'camera.dart';
import 'models/attempt.dart';

class AttemptsPage extends StatefulWidget {
  final int sessionId;  // Accept sessionId instead of passing lists

  const AttemptsPage({
    Key? key,
    required this.sessionId,  // Require sessionId as input
  }) : super(key: key);

  @override
  _AttemptsPageState createState() => _AttemptsPageState();
}

class _AttemptsPageState extends State<AttemptsPage> {
  late Future<List<Attempt>> _attemptsFuture; // Future to hold fetched attempts

  List<double> currentServeScores = [];
  List<double> currentVelocities = [];
  int currentAttemptIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadAttempts(); // Load attempts for the given sessionId when the widget initializes
  }

  // Fetch attempts for the given sessionId
  void _loadAttempts() {
    setState(() {
      _attemptsFuture = Attempt.fetchBySession(
          widget.sessionId); // Fetch attempts for session
    });
  }

  // Count the number of attempts based on the number of data points
  int get numberOfAttempts => currentServeScores.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attempts for Session ${widget.sessionId}"),  // Show sessionId in title
      ),
      backgroundColor: Colors.blueGrey[900],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<List<Attempt>>(
              future: _attemptsFuture,  // Use the fetched attempts future
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator()); // Show loading spinner
                } else if (snapshot.hasError) {
                  return const Center(child: Text('Error loading attempts')); // Show error message
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No attempts found')); // Handle no attempts
                } else {
                  final attempts = snapshot.data!;
                  currentServeScores = attempts.map((a) => a.serveScore ?? 0.0).toList();
                  currentVelocities = attempts.map((a) => a.velocity?.toDouble() ?? 0.0).toList();

                  return Expanded(
                    child: Column(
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
                                  });

                                  // Navigate to FeedbackPage on tap with data specific to each attempt
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FeedbackPage(
                                        attemptNumber: attempts[index].number!,  // Use attempt Number
                                        sessionId: widget.sessionId,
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
                  );
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'cameraButtonInAttempts',
        onPressed: () async {
          int currentAttemptNumber = currentAttemptIndex + 2;
          // Navigate to CameraPage
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CameraPage(
                attemptNumber: currentAttemptNumber, // Pass current attempt number
                sessionId: widget.sessionId, // Pass session ID
              ),
            ),
          );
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
