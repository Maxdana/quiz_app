import 'package:flutter/material.dart';
import '../models/questions.dart';
import '../state/quiz_scope.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ResultScreen');
    final state = QuizScope.of(context);
    final answers = state.answers;

    int score = 0;

    for (int i = 0; i < answers.length; i++) {
      if (answers[i] == questions[i].correctAnswer) {
        score++;
      }
    }

    final percent = score / questions.length * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Результати вікторини'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Ваш результат: $score з ${questions.length}',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Правильних відповідей: ${percent.toStringAsFixed(1)}%',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 24),
          const Text(
            'Помилки:',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (score == questions.length)
            const Text('Помилок немає!'),
          for (int i = 0; i < answers.length; i++)
            if (answers[i] != questions[i].correctAnswer)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        questions[i].text,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Ваша відповідь: ${questions[i].answers[answers[i]]}',
                        style: const TextStyle(color: Colors.red),
                      ),
                      Text(
                        'Правильна відповідь: ${questions[i].answers[questions[i].correctAnswer]}',
                        style: const TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo.shade900,
              foregroundColor: Colors.white,
            ),
            onPressed: state.restart,
            child: const Text('Пройти ще раз'),
          ),
        ],
      ),
    );
  }
}
