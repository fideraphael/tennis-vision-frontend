import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'drawer.dart';

class AttemptsPage extends StatefulWidget {
  final List<List<double>> allServeScores;
  final List<List<double>> allVelocities;
  final List<String> attempts;

  const AttemptsPage({
    Key? key,
    required this.allServeScores,
    required this.allVelocities,
    required this.attempts,
  }) : super(key: key);

  @override
  _AttemptsPageState createState() => _AttemptsPageState();
}

class _AttemptsPageState extends State<AttemptsPage> {
  List<double> currentServeScores = []; // To hold the scores of the currently selected attempt
  List<double> currentVelocities = [];   // To hold the velocities of the currently selected attempt

  @override
  void initState() {
    super.initState();
    // Initialize with the first attempt's scores and velocities
    currentServeScores = widget.allServeScores.isNotEmpty ? widget.allServeScores[0] : [];
    currentVelocities = widget.allVelocities.isNotEmpty ? widget.allVelocities[0] : [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attempts"),
      ),
      drawer: const AppDrawer(),
      backgroundColor: Colors.blueGrey[900], // Page background color
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Graphs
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

            // Central Text (e.g. Review)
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

            // Attempts List
            Expanded(
              flex: 4,
              child: ListView.builder(
                itemCount: widget.attempts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        // Update the graph data for both serve scores and velocities
                        currentServeScores = widget.allServeScores[index];
                        currentVelocities = widget.allVelocities[index];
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
                          widget.attempts[index],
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
