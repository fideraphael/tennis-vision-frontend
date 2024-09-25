import 'package:flutter/material.dart';

class SessionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              decoration: BoxDecoration(
                color: Color(0xFF314D65),
                image: DecorationImage(
                  image: NetworkImage("https://via.placeholder.com/1130x764"),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
              child: Column(
                children: [
                  _buildAppBar(),
                  Expanded(
                    child: Center(
                      child: _buildStartSessionButton(constraints),
                    ),
                  ),
                  _buildAudioFeedbackToggle(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 38,
      color: Colors.white,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FlutterLogo(size: 24),
          ),
          Spacer(),
          Icon(Icons.menu),
          SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildStartSessionButton(BoxConstraints constraints) {
    return Container(
      width: constraints.maxWidth * 0.8,
      child: ElevatedButton(
        onPressed: () {
          // Add your onPressed logic here
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(
            'Start Session',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _buildAudioFeedbackToggle() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SwitchExample(),
          SizedBox(width: 8),
          Text(
            'Enable Audio Feedback',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}


class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  bool light = true;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: light,
      activeColor: Colors.blue,
      onChanged: (bool value) {
        setState(() {
          light = value;
        });
      },
    );
  }
}