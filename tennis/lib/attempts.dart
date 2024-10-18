import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'feedback.dart';
import 'camera.dart';
import 'models/attempt.dart';
import 'models/session.dart';
import 'services/api_service.dart';
import 'services/db_helper.dart';
import 'dart:async';
import 'final_review.dart';

class AttemptsPage extends StatefulWidget {
  final int sessionId;
  final String sessionUUID;
  final bool sessionStatus;

  const AttemptsPage({
    Key? key,
    required this.sessionId,
    required this.sessionUUID,
    required this.sessionStatus,
  }) : super(key: key);

  @override
  _AttemptsPageState createState() => _AttemptsPageState();
}

class _AttemptsPageState extends State<AttemptsPage> {
  late Future<List<Attempt>> _attemptsFuture;
  final ApiService apiService = ApiService();
  late bool sessionStat;
  late double averageVelocity = 0.0;
  late double averageServeScore = 0.0;
  late String sessionReview = "";

  List<double> currentServeScores = [];
  List<double> currentVelocities = [];
  int currentAttemptIndex = 0;
  Timer? _timer; // Timer instance

  @override
  void initState() {
    super.initState();
    _loadAttempts();
    sessionStat = widget.sessionStatus;
    if (!sessionStat) {
      // Fetch the session review from the database if sessionStat is false
      _loadSessionReview();
    }
    _timer = Timer.periodic(const Duration(seconds: 15), (timer) {
      _loadAttempts(); // Reload attempts every 15 seconds
    });
  }

  void _loadAttempts() {
    setState(() {
      _attemptsFuture = Attempt.fetchBySession(widget.sessionId);
    });
  }

  Future<void> _loadSessionReview() async {
    final review = await DatabaseHelper().getSessionReviewById(widget.sessionId);
    setState(() {
      sessionReview = review ?? "No review available for this session.";
    });
  }

  void _navigateToSessionReview(BuildContext context, int sessionId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SessionReviewPage(
          sessionId: sessionId, // Pass the session ID to the SessionReviewPage
        ),
      ),
    );
  }

  Future<void> _endSession() async {
    try {
      final response = await apiService.endSession(widget.sessionUUID);
      setState(() {
        sessionStat = false;
        averageVelocity = response['average_velocity'];
        averageServeScore = response['average_score'];
        sessionReview = response['session_review'];
      });

      final updatedSession = Session(
        id: widget.sessionId, // Use the session ID from widget
        sessionReview: response['session_review'], // Update session review from the response
        averageServeScore: response['average_score']?.toDouble(), // Convert to double if necessary
        averageVelocity: response['average_velocity']?.toDouble(), // Convert to double if necessary
      );

      // Call the database helper to update the session
      await DatabaseHelper().updateSession(updatedSession);

      // _navigateToSessionReview(context, widget.sessionId);
      print('Session ended successfully');
    } catch (e) {
      print('Error ending session: $e');
      _navigateToSessionReview(context, widget.sessionId);
    }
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
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3), // White with 30% opacity
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                              ),
                              child: Text(
                                sessionReview.isEmpty
                                    ? "Review your attempts and put your phone on the side of the field when recording new attempts"
                                    : sessionReview,
                                style: const TextStyle(
                                  fontSize: 16, // Increased font size
                                  color: Colors.white, // White text color
                                  fontWeight: FontWeight.bold, // Bold text
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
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
            if (!sessionStat) // Show the button only if sessionStat is false
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                child: ElevatedButton(
                  onPressed: () async {
                    // Create a session object with updated values
                    Session updatedSession = Session(
                      id: widget.sessionId, // Use the sessionId stored in widget
                      sessionReview: sessionReview, // Replace with your updated review
                      averageServeScore: averageServeScore, // Replace with your updated average serve score
                      averageVelocity: averageVelocity, // Replace with your updated average velocity
                    );

                    // Update the session in the database
                    await DatabaseHelper().updateSession(updatedSession);


                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff505446),
                    shape: const StadiumBorder(),
                    minimumSize: const Size(260, 50),
                  ),
                  child: const Text(
                    "See Full Session Review",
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
      ),
      floatingActionButton: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
                FloatingActionButton(
                  heroTag: 'checkmarkButton',
                  onPressed: () async {
                    await _endSession();
                  },
                  tooltip: 'Confirm Attempt',
                  child: const Icon(Icons.check),
                ),
              const SizedBox(height: 16), // Space between buttons
              if (sessionStat)
                FloatingActionButton(
                  heroTag: 'cameraButtonInAttempts',
                  onPressed: () async {
                    int currentAttemptNumber = currentAttemptIndex + 2;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CameraPage(
                          attemptNumber: currentAttemptNumber,
                          sessionId: widget.sessionId,
                          sessionUUID: widget.sessionUUID,
                        ),
                      ),
                    ).then((_) {
                      _loadAttempts();
                    });
                  },
                  tooltip: 'Go to Camera',
                  child: const Icon(Icons.camera_alt),
                ),
            ],
          ),
        ],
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
