import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/main.dart';

void main() {
  testWidgets('Перевірка запуску вікторини', (tester) async {
    await tester.pumpWidget(const QuizApp());

    expect(find.text('Питання 1 з 8'), findsOneWidget);
    expect(find.text('Бали: 0'), findsOneWidget);
    expect(find.text('Підтвердити'), findsOneWidget);
  });
}