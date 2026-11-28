import 'package:flutter/material.dart';
import '../models/questions.dart';
import '../state/quiz_scope.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? selectedAnswer;
  bool confirmed = false;

  @override
  Widget build(BuildContext context) {
    final state = QuizScope.of(context);

    final index = confirmed
        ? state.answers.length - 1
        : state.answers.length;

    final question = questions[index];

    int score = 0;
    for (int i = 0; i < state.answers.length; i++) {
      if (state.answers[i] == questions[i].correctAnswer) {
        score++;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Питання ${index + 1} з ${questions.length}'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Бали: $score'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.text,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            for (int i = 0; i < question.answers.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: confirmed &&
                            i == question.correctAnswer
                        ? Colors.green
                        : confirmed && i == selectedAnswer
                            ? Colors.red
                            : i == selectedAnswer
                                ? Colors.blue.shade200
                                : Colors.white,
                    foregroundColor: Colors.black,
                    disabledBackgroundColor:
                        i == question.correctAnswer
                            ? Colors.green
                            : i == selectedAnswer
                                ? Colors.red
                                : Colors.white,
                    disabledForegroundColor: Colors.black,
                  ),
                  onPressed: confirmed
                      ? null
                      : () {
                          setState(() {
                            selectedAnswer = i;
                          });
                        },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(question.answers[i]),
                  ),
                ),
              ),
            if (confirmed)
              Text(
                'Правильна відповідь: '
                '${question.answers[question.correctAnswer]}',
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade900,
                foregroundColor: Colors.white,
              ),
              onPressed: selectedAnswer == null
                  ? null
                  : () {
                      if (!confirmed) {
                        setState(() {
                          confirmed = true;
                        });
                        state.addAnswer(selectedAnswer!);
                      } else {
                        setState(() {
                          selectedAnswer = null;
                          confirmed = false;
                        });
                        state.nextQuestion();
                      }
                    },
              child: Text(
                confirmed ? 'Далі' : 'Підтвердити',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
