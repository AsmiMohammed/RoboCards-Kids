import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/domain/entities/quiz_question.dart';

abstract class LearningRepository {
  List<LessonCategory> getLessonCategories();
  List<QuizQuestion> getQuizQuestions();
}
