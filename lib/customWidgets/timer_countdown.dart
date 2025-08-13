import 'dart:async';
import 'package:flutter/material.dart';

class CountdownTimer extends StatefulWidget {
  final int startSeconds;
  const CountdownTimer({super.key, required this.startSeconds});

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late int _remainingSeconds;
  Timer? _timer;
  void initState() {
    super.initState();
    _remainingSeconds = widget.startSeconds;
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Timer"),
      ),
      body: Center(
        child: Text("Time left :$_remainingSeconds"),
      ),
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer!.cancel();
  }
}

// // Usage in main
// void main() {
//   runApp(MaterialApp(
//     home: Scaffold(
//       body: Center(
//         child: CountdownTimer(startSeconds: 10),
//       ),
//     ),
//   ));
// }
