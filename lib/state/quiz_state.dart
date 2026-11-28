import 'package:flutter/material.dart';
import '../models/questions.dart';

class QuizState extends ChangeNotifier {
  final List<int> answers = [];
  bool finished = false;

  void addAnswer(int answer) {
    answers.add(answer);
    notifyListeners();
  }

  void nextQuestion() {
    finished = answers.length == questions.length;
    notifyListeners();
  }

  void restart() {
    answers.clear();
    finished = false;
    notifyListeners();
  }
}
