  import 'package:flutter/material.dart';

  class ProgressIndicator extends StatelessWidget {
    final double progress; // The progress value

    const ProgressIndicator({super.key, required this.progress});

    @override
    Widget build(BuildContext context) {
      return ProgressIndicatorExample(progress: progress); // Pass the progress value
    }
  }

  class ProgressIndicatorExample extends StatefulWidget {
    final double progress; // Declare progress as a parameter

    const ProgressIndicatorExample({super.key, required this.progress});

    @override
    State<ProgressIndicatorExample> createState() => _ProgressIndicatorExampleState();
  }

  class _ProgressIndicatorExampleState extends State<ProgressIndicatorExample> with TickerProviderStateMixin {
    late AnimationController controller;
    late Animation<Color?> colorAnimation;

    @override
    void initState() {
      super.initState();

      controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..addListener(() {
        if (controller.value >= widget.progress) {
          controller.stop();
        }
        setState(() {});
      });

      colorAnimation = TweenSequence<Color?>([
        TweenSequenceItem(
          tween: ColorTween(begin: Colors.red[900], end: Colors.yellow[600]),
          weight: 75,
        ),
        TweenSequenceItem(
          tween: ColorTween(begin: Colors.yellow[600], end: Colors.green[900]),
          weight: 25,
        ),
      ]).animate(controller);

      controller.forward(); // Start the animation
    }

    @override
    void dispose() {
      controller.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      final screenWidth = MediaQuery.of(context).size.width;

      return SizedBox(
        width: screenWidth * 0.15, // Adjust width
        height: screenWidth * 0.15, // Adjust height for a square shape
        child: Container(
          color: Colors.white, // Background color
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color?>(colorAnimation.value),
                value: controller.value, // Progress value
                semanticsLabel: 'Circular progress indicator',
              ),
              Text(
                '${(controller.value * 100).toStringAsFixed(1)}%',
                style: TextStyle(
                  fontSize: screenWidth * 0.025, // Responsive font size
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
