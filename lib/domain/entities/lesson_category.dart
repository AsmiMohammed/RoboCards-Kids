import 'package:robocards_kids/domain/entities/flash_card.dart';

class LessonCategory {
  const LessonCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.flashCards,
  });

  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final List<FlashCard> flashCards;

  int get cardCount => flashCards.length;
}
