import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';
import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/domain/entities/quiz_question.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/domain/repositories/learning_repository.dart';
import 'package:robocards_kids/presentation/screens/lessons_screen.dart';
import 'package:robocards_kids/presentation/screens/quiz_screen.dart';
import 'package:robocards_kids/presentation/screens/results_screen.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';
import 'package:robocards_kids/presentation/widgets/main_menu_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.learningRepository,
    required this.resultSummary,
    required this.onQuizCompleted,
  });

  final LearningRepository learningRepository;
  final ResultSummary resultSummary;
  final Future<ResultSummary> Function(int score, int total) onQuizCompleted;

  @override
  Widget build(BuildContext context) {
    final List<LessonCategory> categories = learningRepository
        .getLessonCategories();
    final List<QuizQuestion> quizQuestions = learningRepository
        .getQuizQuestions();
    final int totalFlashCards = categories.fold<int>(
      0,
      (int total, LessonCategory item) => total + item.cardCount,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('RoboCards Kids')),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: <Widget>[
              _HeroCard(
                badgeTitle: resultSummary.badgeTitle,
                badgeEmoji: resultSummary.badgeEmoji,
                categoriesCount: categories.length,
                flashCardsCount: totalFlashCards,
                quizCount: quizQuestions.length,
                hasResults: resultSummary.hasResults,
              ),
              const SizedBox(height: 20),
              MainMenuButton(
                title: 'ابدأ بطاقات المراجعة',
                subtitle: 'اختَر درساً، قلّب البطاقة، وشوف واش عرفتي الجواب.',
                emoji: '🃏',
                icon: Icons.style_rounded,
                accentColor: AppColors.lessonPalette[0],
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          LessonsScreen(categories: categories),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              MainMenuButton(
                title: 'اختبار سريع',
                subtitle: 'جاوب عن 20 سؤالاً وخذ النتيجة مباشرة.',
                emoji: '⚡',
                icon: Icons.quiz_rounded,
                accentColor: AppColors.lessonPalette[1],
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => QuizScreen(
                        questions: quizQuestions,
                        onQuizCompleted: onQuizCompleted,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              MainMenuButton(
                title: 'النتائج',
                subtitle: 'شوف آخر نقطة، أفضل نتيجة، والشارة ديالك.',
                emoji: '🏅',
                icon: Icons.emoji_events_rounded,
                accentColor: AppColors.lessonPalette[2],
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          ResultsScreen(summary: resultSummary),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '🎒 كيف تستعمل التطبيق؟',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '1. اختَر درساً من البطاقات.\n2. قلّب البطاقة وشوف الجواب.\n3. من بعد جرّب الاختبار السريع وسجّل نتيجتك.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.badgeTitle,
    required this.badgeEmoji,
    required this.categoriesCount,
    required this.flashCardsCount,
    required this.quizCount,
    required this.hasResults,
  });

  final String badgeTitle;
  final String badgeEmoji;
  final int categoriesCount;
  final int flashCardsCount;
  final int quizCount;
  final bool hasResults;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: <Color>[
            Color(0xFFFFFFFF),
            Color(0xFFEAF4FF),
            Color(0xFFFFF3D5),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'مرحبا يا بطل الروبوتيك! 🤖',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 10),
          Text(
            'راجع دروس الورشة بطريقة ممتعة: بطاقات سريعة، أسئلة قصيرة، ونتائج محفوظة على جهازك.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: <Widget>[
                Text(badgeEmoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    hasResults ? 'آخر شارة: $badgeTitle' : 'جاهز لأول اختبار؟',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: <Widget>[
              _StatChip(label: '$categoriesCount دروس', emoji: '📚'),
              _StatChip(label: '$flashCardsCount بطاقة', emoji: '🃏'),
              _StatChip(label: '$quizCount سؤال', emoji: '❓'),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.emoji});

  final String label;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Text(
        '$emoji  $label',
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
