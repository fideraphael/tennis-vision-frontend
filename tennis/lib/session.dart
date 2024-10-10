import 'package:flutter/material.dart';
import 'models/session.dart'; // Import the enhanced Session model
import 'drawer.dart';

class SessionPage extends StatefulWidget {
  @override
  _SessionPageState createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage> {
  late Future<List<Session>> _sessionsFuture; // Future to hold fetched sessions

  @override
  void initState() {
    super.initState();
    _loadSessions(); // Load sessions when the widget initializes
  }

  // Method to load sessions using the model
  void _loadSessions() {
    setState(() {
      _sessionsFuture = Session.fetchAll(); // Fetch all sessions using the Session model
    });
  }

  // Method to add a new session and refresh the session list
  Future<void> _addNewSession() async {
    final newSession = Session(
      id: null,  // Auto-incremented by SQLite
      sessionReview: "No attempts yet",
      averageServeScore: null,
      averageVelocity: null,
    );
    
    // Save the new session to the database
    await newSession.save();
    
    // Reload the list of sessions after insertion
    _loadSessions();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Define uniform width and height for sessions
    final double sessionWidth = screenWidth * 0.9;
    final double sessionHeight = screenHeight * 0.13; // Adjustable

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sessions'),
      ),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: const Color(0xFFD0E4C0), // Light green background
              padding: const EdgeInsets.all(16.0),
              child: FutureBuilder<List<Session>>(
                future: _sessionsFuture, // The future to wait for
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator()); // Loading spinner while data is being fetched
                  } else if (snapshot.hasError) {
                    return const Center(child: Text('Error loading sessions')); // Error message in case of failure
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No sessions found')); // Message if no data
                  } else {
                    final sessions = snapshot.data!;
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          for (var session in sessions)
                            Container(
                              width: sessionWidth,
                              height: sessionHeight,
                              margin: const EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 6.0,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Session ${session.id}',
                                      style: const TextStyle(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff505446),
                                      ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      session.sessionReview,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Avg. Score: ${session.averageServeScore}',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                        Text(
                                          'Avg. Velocity: ${session.averageVelocity} km/h',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ),

          // Button at the bottom, now inserts a session into the database
          Container(
            color: const Color(0xFFD0E4C0), // Match session list background
            width: double.infinity, // Make sure it spans the width of the screen
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () async {
                // Insert a new session into the database when pressed
                await _addNewSession();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff505446), // Darker button color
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
}
