import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robocards_kids/core/theme/app_theme.dart';
import 'package:robocards_kids/data/repositories/local_learning_repository.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/presentation/screens/home_screen.dart';

void main() {
  testWidgets('home screen shows the main actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(),
        home: HomeScreen(
          learningRepository: LocalLearningRepository(),
          resultSummary: const ResultSummary.empty(),
          onQuizCompleted: (int _, int __) async => const ResultSummary.empty(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('RoboCards Kids'), findsOneWidget);
    expect(find.byIcon(Icons.style_rounded), findsOneWidget);
    expect(find.byIcon(Icons.quiz_rounded), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byIcon(Icons.emoji_events_rounded),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();

    expect(find.byIcon(Icons.emoji_events_rounded), findsOneWidget);
  });
}
