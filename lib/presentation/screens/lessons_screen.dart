import 'package:flutter/material.dart';
import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/presentation/screens/flash_cards_screen.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';
import 'package:robocards_kids/presentation/widgets/category_card.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key, required this.categories});

  final List<LessonCategory> categories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الدروس')),
      body: AppBackground(
        child: SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            itemCount: categories.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: 14),
            itemBuilder: (BuildContext context, int index) {
              if (index == 0) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Text(
                      'اختَر الدرس اللي بغيتي تراجع. كل درس فيه بطاقات قصيرة وسهلة الفهم.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                );
              }

              final LessonCategory category = categories[index - 1];
              return CategoryCard(
                category: category,
                colorIndex: index - 1,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) =>
                          FlashCardsScreen(category: category),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
