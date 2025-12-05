import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xylophone App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
      ),
      home: const Player(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Player extends StatefulWidget {
  const Player({super.key});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  final Set<int> _pressedKeys = {};

  void playSound(String assetPath, {double playbackRate = 1.0}) async {
    final player = AudioPlayer();
    await player.setPlaybackRate(playbackRate);
    await player.play(AssetSource(assetPath), volume: 1.0);
  }

  Widget buildKey({
    required int index,
    required Color color,
    required Color borderColor,
    required String soundFile,
    double playbackRate = 1.0,
  }) {
    bool isPressed = _pressedKeys.contains(index);

    return Expanded(
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _pressedKeys.add(index));
          playSound(soundFile, playbackRate: playbackRate);
        },
        onTapUp: (_) => setState(() => _pressedKeys.remove(index)),
        onTapCancel: () => setState(() => _pressedKeys.remove(index)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          decoration: BoxDecoration(
            color: isPressed ? color : color,
            border: Border.all(color: color, width: 3.0),
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: isPressed
                ? [
              BoxShadow(
                color: color,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ]
                : [],
          ),
          transform: isPressed
              ? (Matrix4.identity()..scale(0.98, 0.98))
              : Matrix4.identity(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildKey(index: 0, color: Colors.red, borderColor: Colors.red.shade800, soundFile: 'audio/DO.mp3'),
            buildKey(index: 1, color: Colors.orange, borderColor: Colors.orange.shade800, soundFile: 'audio/RE.mp3'),
            buildKey(index: 2, color: Colors.yellow, borderColor: Colors.yellow.shade800, soundFile: 'audio/MI.mp3'),
            buildKey(index: 3, color: Colors.lime, borderColor: Colors.lime.shade800, soundFile: 'audio/FA.mp3'),
            buildKey(index: 4, color: Colors.green, borderColor: Colors.green.shade800, soundFile: 'audio/SOL.mp3'),
            buildKey(index: 5, color: Colors.cyan, borderColor: Colors.cyan.shade800, soundFile: 'audio/LA.mp3'),
            buildKey(index: 6, color: Colors.blue, borderColor: Colors.blue.shade800, soundFile: 'audio/SI.mp3'),
            buildKey(
              index: 7,
              color: Colors.purple,
              borderColor: Colors.purple.shade800,
              soundFile: 'audio/DO.mp3',
              playbackRate: 1.5, // higher pitch for last DO
            ),
          ],
        ),
      ),
    );
  }
}
