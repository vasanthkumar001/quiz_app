import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';

abstract class QuizRepository {
  Future<void> addQuiz(QuizEntity quiz);

  Future<List<QuizEntity>> getAllQuizzes();

  Future<void> deleteQuiz(String quizId);

  Future<void> updateQuizStatus({
    required String quizId,
    required bool isActive,
  });
}
