import 'package:flutter/material.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'state/quiz_state.dart';
import 'state/quiz_scope.dart';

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
    debugPrint('build: QuizApp');
    return QuizScope(
      quizState: quizState,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Розстріляне відродження',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.grey.shade100,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.indigo.shade900,
            foregroundColor: Colors.white,
          ),
        ),
        home: Builder(
          builder: (context) {
            final state = QuizScope.of(context);

            return state.finished
                ? const ResultScreen()
                : const QuizScreen();
          },
        ),
      ),
    );
  }
}
