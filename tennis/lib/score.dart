    import 'package:flutter/material.dart';

    class ProgressIndicator extends StatelessWidget {
      final double progress; // The progress value

      const ProgressIndicator({super.key, required this.progress});

      @override
      Widget build(BuildContext context) {
        return MaterialApp(
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: const Color(0xff6750a4),
          ),
          home: ProgressIndicatorExample(progress: progress), // Pass the progress value
        );
      }
    }

    class ProgressIndicatorExample extends StatefulWidget {
      final double progress; // Declare progress as a parameter

      const ProgressIndicatorExample({super.key, required this.progress});

      @override
      State<ProgressIndicatorExample> createState() =>
          _ProgressIndicatorExampleState();
    }

    class _ProgressIndicatorExampleState extends State<ProgressIndicatorExample>
        with TickerProviderStateMixin {
      late AnimationController controller;
      late Animation<Color?> colorAnimation;

      @override
      void initState() {
        super.initState();

        controller = AnimationController(
          vsync: this,
          duration: const Duration(seconds: 2),
        )..addListener(() {
          if (controller.value >= widget.progress) { // Use the passed progress value
            controller.stop();
          }
          setState(() {});
        });

        // Create a color animation from red to green.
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
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color?>(colorAnimation.value),
                      value: controller.value, // Progress value
                      semanticsLabel: 'Circular progress indicator',
                    ),
                    Text(
                      '${(controller.value * 100).toStringAsFixed(1)}%',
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