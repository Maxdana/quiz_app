import 'package:flutter/material.dart';
import 'quiz_state.dart';

class QuizScope extends InheritedNotifier<QuizState> {
  const QuizScope({
    super.key,
    required QuizState quizState,
    required super.child,
  }) : super(notifier: quizState);

  static QuizState of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<QuizScope>()!
        .notifier!;
  }
}
