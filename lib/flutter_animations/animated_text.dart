import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class AnimatedText extends StatelessWidget {
  const AnimatedText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animated Text")),
      body: Column(
        children: [
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                "Animated Text 1",
                textStyle: TextStyle(
                  color: Colors.red,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),

                speed: Duration(milliseconds: 400),
              ),
            ],
            repeatForever: true,
            pause: Duration(microseconds: 200),
            displayFullTextOnTap: true,
            stopPauseOnTap: true,
            totalRepeatCount: 3,
          ),
          SizedBox(height: 20),
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                "Animated Text 2",
                textStyle: TextStyle(
                  color: Colors.deepPurpleAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),

                speed: Duration(milliseconds: 300),
              ),
            ],
            repeatForever: true,
            pause: Duration(seconds: 1),
            displayFullTextOnTap: true,
            stopPauseOnTap: true,
            totalRepeatCount: 3,
          ),
        ],
      ),
    );
  }
}
