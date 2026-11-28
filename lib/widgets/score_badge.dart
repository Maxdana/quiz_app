import 'package:flutter/material.dart';
import '../models/questions.dart';
import '../state/quiz_scope.dart';

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('build: ScoreBadge');

    final state = QuizScope.of(context);

    int score = 0;
    for (int i = 0; i < state.answers.length; i++) {
      if (state.answers[i] == questions[i].correctAnswer) {
        score++;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Бали: $score'),
    );
  }
}
