import 'package:flutter/material.dart';
import "styled_text.dart";

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});
  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/quiz-logo.png",
          width: 200,
          color: Colors.amber,
        ),
        SizedBox(height: 50),
        StyledText(
          text: "Learn Flutter the fun way!",
          size: 28,
          color: const Color.fromARGB(255, 180, 205, 202),
        ),
        SizedBox(height: 50),
        OutlinedButton.icon(
          icon: Icon(
            Icons.arrow_right_alt,
            color: const Color.fromARGB(255, 213, 212, 209),
            size: 25,
            blendMode: BlendMode.exclusion,
          ),

          style: OutlinedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 191, 120, 195),
          ),
          onPressed: startQuiz,
          label: StyledText(
            text: "Start game",
            size: 18,
            color: const Color.fromARGB(255, 17, 24, 63),
          ),
        ),
      ],
    );
  }
}
