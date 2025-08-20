
import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Row(
              children: [
                Icon(
                  data['userAnswer'] == data['correctAnswer']
                      ? Icons.check
                      : Icons.close,
                  color: data['userAnswer'] == data['correctAnswer']
                      ? Colors.green
                      : const Color.fromARGB(162, 238, 6, 6),
                ),
                CircleAvatar(
                  backgroundColor: Colors.amber,
                  child: Text(
                    ((data['questionIndex'] as int) + 1).toString(),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                        data['question'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Your answer: ${data['userAnswer']}.',
                        style: TextStyle(fontSize: 12, color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'Correct answer: ${data['correctAnswer']}.',
                        style: TextStyle(fontSize: 12, color: Colors.green),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
