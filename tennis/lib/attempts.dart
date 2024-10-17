import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'feedback.dart';
import 'camera.dart';
import 'models/attempt.dart';

class AttemptsPage extends StatefulWidget {
  final int sessionId;

  const AttemptsPage({
    Key? key,
    required this.sessionId,
  }) : super(key: key);

  @override
  _AttemptsPageState createState() => _AttemptsPageState();
}

class _AttemptsPageState extends State<AttemptsPage> {
  late Future<List<Attempt>> _attemptsFuture;

  List<double> currentServeScores = [];
  List<double> currentVelocities = [];
  int currentAttemptIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadAttempts();
  }

  void _loadAttempts() {
    setState(() {
      _attemptsFuture = Attempt.fetchBySession(widget.sessionId);
    });
  }

  int get numberOfAttempts => currentServeScores.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attempts for Session ${widget.sessionId}"),
      ),
      backgroundColor: Colors.blueGrey[900],
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding around the whole content
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<List<Attempt>>(
              future: _attemptsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text('Error loading attempts'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      'No attempts found',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                } else {
                  final attempts = snapshot.data!;
                  currentServeScores = attempts.map((a) => a.serveScore).toList();
                  currentVelocities = attempts.map((a) => a.velocity.toDouble()).toList();

                  return Expanded(
                    child: Column(
                      children: [
                        const SizedBox(height: 16), // Padding above the graph
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0), // Padding between the edge and graphs
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3), // Transparent white background
                                borderRadius: BorderRadius.circular(10),
                              ),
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
                          ),
                        ),
                        const SizedBox(height: 16), // Padding below the graph
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3), // White with 30% opacity
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                              ),
                              child: const Text(
                                "Review your attempts and put your phone on the side of the field when recording new attempts",
                                style: TextStyle(
                                  fontSize: 20, // Increased font size
                                  color: Colors.white, // White text color
                                  fontWeight: FontWeight.bold, // Bold text
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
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

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FeedbackPage(
                                        attemptNumber: attempts[index].number,
                                        sessionId: widget.sessionId,
                                      ),
                                    ),
                                  ).then((_) {
                                    _loadAttempts();
                                  });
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
                                      style: const TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),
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

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CameraPage(
                attemptNumber: currentAttemptNumber,
                sessionId: widget.sessionId,
              ),
            ),
          ).then((_) {
            _loadAttempts();
          });
        },
        tooltip: 'Go to Camera',
        child: const Icon(Icons.camera_alt),
      ),
    );
  }

  Widget _buildGraph(List<double> data, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(8.0), // Padding for the graph
            decoration: BoxDecoration(
              color: Colors.transparent, // Transparent background
              borderRadius: BorderRadius.circular(10), // Rounded corners
            ),
            child: LineChart(
              LineChartData(
                lineBarsData: [
                  LineChartBarData(
                    spots: data
                        .asMap()
                        .entries
                        .map((e) => FlSpot(double.parse(e.key.toDouble().toStringAsFixed(2)), e.value))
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
        ),
      ],
    );
  }
}
