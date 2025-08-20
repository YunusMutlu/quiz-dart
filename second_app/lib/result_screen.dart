import 'package:flutter/material.dart';
import 'package:second_app/answer_button.dart';
import 'package:second_app/data/question.dart';
import 'question_summary.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    required this.onRestart,
    required this.closeQuiz,
    required this.choosenAnswers,
    super.key,
  });
  final void Function() onRestart;
  final void Function() closeQuiz;
  final List<String> choosenAnswers;
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < choosenAnswers.length; i++) {
      summary.add({
        'questionIndex': i,
        'question': questions[i].question,
        'correctAnswer': questions[i].answers[0],
        'userAnswer': choosenAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = questions.length;
    final correctAnswers = choosenAnswers
        .where(
          (answer) =>
              answer == questions[choosenAnswers.indexOf(answer)].answers[0],
        )
        .length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Your Results',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'You answered $correctAnswers out of $totalQuestions questions correctly!',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            QuestionSummary(getSummaryData()),
            SizedBox(height: 30),
            AnswerButton(onTap: onRestart, text: 'Restart Quiz'),
            SizedBox(height: 30),
            AnswerButton(onTap: closeQuiz, text: 'Close Quiz'),
          ],
        ),
      ),
    );
  }
}
