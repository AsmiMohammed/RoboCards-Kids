import 'package:flutter_test/flutter_test.dart';
import 'package:robocards_kids/data/local/robotics_content.dart';
import 'package:robocards_kids/data/repositories/local_learning_repository.dart';

void main() {
  test('repository returns categories with real flash card content', () {
    final LocalLearningRepository repository = LocalLearningRepository();
    final categories = repository.getLessonCategories();

    expect(categories, hasLength(6));
    expect(
      categories.fold<int>(
        0,
        (int total, category) => total + category.flashCards.length,
      ),
      greaterThanOrEqualTo(30),
    );
    expect(
      categories.every((category) => category.flashCards.isNotEmpty),
      isTrue,
    );
  });

  test('quiz content remains available offline', () {
    expect(RoboticsContent.quizQuestions.length, greaterThanOrEqualTo(20));
  });
}
