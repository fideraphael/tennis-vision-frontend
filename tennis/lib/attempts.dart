import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'drawer.dart';

class AttemptsPage extends StatelessWidget {
  final List<double> serveScores;
  final List<double> velocities;
  final List<String> attempts;

  AttemptsPage({
    required this.serveScores,
    required this.velocities,
    required this.attempts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attempts"),
        ),
      drawer: const AppDrawer(),
      backgroundColor: Colors.blueGrey[900],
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
                    child: _buildGraph(serveScores, "Serve Score"),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildGraph(velocities, "Velocity"),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Central Text (e.g. Review)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.lightGreen[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "Review your attempts and adjust accordingly",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            SizedBox(height: 16),

            // Attempts List
            Expanded(
              flex: 4,
              child: ListView.builder(
                itemCount: attempts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.lightGreen[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        attempts[index],
                        style: TextStyle(fontSize: 18),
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
        Text(
          title,
          style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          ),
        ),
        SizedBox(height: 8),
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
                  gradient: LinearGradient(
                    colors: [Colors.lightGreen, Colors.green],
                  ), // Use gradient instead of colors
                  dotData: FlDotData(show: false),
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
