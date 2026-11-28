import 'package:flutter/material.dart';
import 'models/questions.dart';
import 'screens/quiz_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  final List<int> answers = [];
  bool finished = false;

  @override
  Widget build(BuildContext context) {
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
      home: finished
          ? const Scaffold(
              body: Center(
                child: Text('Вікторину завершено'),
              ),
            )
          : QuizScreen(
              answers: answers,
              onAnswer: (answer) {
                setState(() {
                  answers.add(answer);
                });
              },
              onChanged: () {
                setState(() {
                  finished = answers.length == questions.length;
                });
              },
            ),
    );
  }
}
