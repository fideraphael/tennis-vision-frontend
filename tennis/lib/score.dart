import 'package:flutter/material.dart';

class ProgressIndicator extends StatelessWidget {
  const ProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xff6750a4),
      ),
      home: const ProgressIndicatorExample(),
    );
  }
}

class ProgressIndicatorExample extends StatefulWidget {
  const ProgressIndicatorExample({super.key});

  @override
  State<ProgressIndicatorExample> createState() =>
      _ProgressIndicatorExampleState();
}

class _ProgressIndicatorExampleState extends State<ProgressIndicatorExample>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Color?> colorAnimation; // Field for color animation

  final double targetValue = 0.67;

  @override
  void initState() {
    super.initState(); // Ensure super.initState() is called first

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..addListener(() {
      // Check if the animation reaches or exceeds the target value.
      if (controller.value >= targetValue) {
        controller.stop();
      }
      setState(() {});
    });

    // Create a color animation that goes from red to green
    colorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.red[900], end: Colors.yellow[600]),
        weight: 75, // 50% for red to yellow
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.yellow[600], end: Colors.green[900]),
        weight: 25, // 50% for yellow to green
      ),
    ]).animate(controller);

    controller.forward(); // Start the animation.
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              alignment: Alignment.center, // Align text in the center.
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color?>(colorAnimation.value), // Use the color animation
                  value: controller.value, // Use the controller's value.
                  semanticsLabel: 'Circular progress indicator',
                ),
                Text(
                  '${(controller.value * 100).toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
