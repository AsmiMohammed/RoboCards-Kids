import 'package:robocards_kids/data/local/robotics_content.dart';
import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/domain/entities/quiz_question.dart';
import 'package:robocards_kids/domain/repositories/learning_repository.dart';

class LocalLearningRepository implements LearningRepository {
  @override
  List<LessonCategory> getLessonCategories() => RoboticsContent.categories;

  @override
  List<QuizQuestion> getQuizQuestions() => RoboticsContent.quizQuestions;
}
