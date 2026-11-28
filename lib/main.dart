import 'package:flutter/material.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'state/quiz_state.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  final QuizState quizState = QuizState();

  @override
  void dispose() {
    quizState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: quizState,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Розстріляне відродження',
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.grey.shade100,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.indigo.shade900,
              foregroundColor: Colors.white,
            ),
          ),
          home: quizState.finished
              ? ResultScreen(
                  answers: quizState.answers,
                  onRestart: quizState.restart,
                )
              : QuizScreen(
                  answers: quizState.answers,
                  onAnswer: quizState.addAnswer,
                  onChanged: quizState.nextQuestion,
                ),
        );
      },
    );
  }
}
