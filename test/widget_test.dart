import 'package:daily_coding_app/main.dart';
import 'package:daily_coding_app/models/coding_question.dart';
import 'package:daily_coding_app/screens/login_screen.dart';
import 'package:daily_coding_app/utils/theme_helper.dart';
import 'package:daily_coding_app/widgets/answer_input.dart';
import 'package:daily_coding_app/widgets/empty_questions_view.dart';
import 'package:daily_coding_app/widgets/question_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget wrap(Widget child) =>
    MaterialApp(home: Scaffold(body: SingleChildScrollView(child: child)));

void main() {
  testWidgets('app is configured with title and theme', (tester) async {
    await tester.pumpWidget(const CodekayApp(home: SizedBox()));

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'Codekay');
    expect(app.theme?.useMaterial3, isTrue);
    expect(app.debugShowCheckedModeBanner, isFalse);
  });

  group('CodingQuestion.fromFirestore', () {
    test('reads fields and ignores difficulty case', () {
      final question = CodingQuestion.fromFirestore('1', {
        'title': 'Two Sum',
        'description': 'Find two numbers.',
        'difficulty': 'HARD',
      });

      expect(question.title, 'Two Sum');
      expect(question.description, 'Find two numbers.');
      expect(question.difficulty, QuestionDifficulty.hard);
    });

    test('falls back to defaults for missing fields', () {
      final question = CodingQuestion.fromFirestore('1', {});

      expect(question.title, 'Untitled Question');
      expect(question.description, 'No description available');
      expect(question.difficulty, QuestionDifficulty.medium);
    });
  });

  test('each difficulty has its own color', () {
    final colors =
        QuestionDifficulty.values.map(ThemeHelper.getDifficultyColor).toSet();

    expect(colors.length, QuestionDifficulty.values.length);
  });

  testWidgets('login screen toggles to sign up', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Sign Up'), findsWidgets);
    expect(find.text('Have Account? Login'), findsOneWidget);
  });

  testWidgets('question card shows question and user', (tester) async {
    await tester.pumpWidget(wrap(const QuestionCard(
      questionData: {'title': 'Two Sum', 'difficulty': 'easy'},
      userEmail: 'dev@example.com',
    )));

    expect(find.text('Two Sum'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Logged in as: dev@example.com'), findsOneWidget);
  });

  testWidgets('empty answer is rejected', (tester) async {
    await tester.pumpWidget(wrap(const AnswerInput()));

    await tester.tap(find.text('Submit Answer'));
    await tester.pump();

    expect(
      find.text('Please write an answer before submitting'),
      findsOneWidget,
    );
  });

  testWidgets('empty state explains how to add questions', (tester) async {
    await tester.pumpWidget(wrap(const EmptyQuestionsView()));

    expect(find.text('No questions available yet'), findsOneWidget);
  });
}
