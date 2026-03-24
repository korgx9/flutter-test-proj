import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Basic Flutter app that changes its background color to a random color
/// when the user taps on the screen.
/// This text added to silence the warning
class FirstFlutterTestApp extends StatelessWidget {
  /// Creates the root application widget.
  /// This text added also to silence the warning
  const FirstFlutterTestApp();
  static const _appBarTitle = 'Hello There!!!';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'What is it?',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const _MyHomePage(title: FirstFlutterTestApp._appBarTitle),
    );
  }
}

class _MyHomePage extends StatefulWidget {
  const _MyHomePage({required this.title});

  final String title;

  @override
  State<_MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<_MyHomePage> {
  Color _backgroundColor = Colors.green;
  int r = 0;
  int g = 0;
  int b = 0;
  double halfLuminance = 0.5;
  String tapToChangeColotText = "Tap me to change my color!";

  void _randomBackgroundColor() {
    const maxRgbValue = 256;
    const opaqueAlpha = 255;

    setState(() {
      final random = Random();

      r = random.nextInt(maxRgbValue);
      g = random.nextInt(maxRgbValue);
      b = random.nextInt(maxRgbValue);

      _backgroundColor = Color.fromARGB(opaqueAlpha, r, g, b);
    });
  }

  Color _foregroundColor() {
    return _backgroundColor.computeLuminance() > halfLuminance
        ? Colors.black
        : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        foregroundColor: _foregroundColor(),
        title: Text(widget.title),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          await SystemSound.play(SystemSoundType.click);
          _randomBackgroundColor();
        },
        child: Align(
          alignment: const Alignment(0, -0.1),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                tapToChangeColotText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: .w500,
                  color: _foregroundColor(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Red: $r",
                style: TextStyle(
                  color: Color.fromARGB(255, r, 0, 0),
                  backgroundColor: Colors.white,
                ),
              ),
              Text(
                "Green: $g",
                style: TextStyle(
                  color: Color.fromARGB(255, 0, g, 0),
                  backgroundColor: Colors.white,
                ),
              ),
              Text(
                "Blue: $b",
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, b),
                  backgroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
