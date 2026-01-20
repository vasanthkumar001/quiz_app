import 'package:quiz_app/features/admin_dashboard/data/data_source/quiz_local_data_source.dart';
import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';
import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';

import '../models/quiz_model.dart';

class QuizRepositoryImpl implements QuizRepository {
  final QuizLocalDataSource localDataSource;

  QuizRepositoryImpl(this.localDataSource);

  @override
  Future<void> addQuiz(QuizEntity quiz) async {
    final quizModel = QuizModel(
      id: quiz.id,
      title: quiz.title,
      description: quiz.description,
      duration: quiz.duration,
      isActive: quiz.isActive,
      questions: quiz.questions
          .map(
            (q) => QuestionModel(
              id: q.id,
              text: q.text,
              options: q.options,
              correctAnswerIndex: q.correctAnswerIndex,
            ),
          )
          .toList(),
    );

    await localDataSource.insertQuiz(quizModel);
  }

  @override
  Future<List<QuizEntity>> getAllQuizzes() async {
    final quizzes = await localDataSource.getAllQuizzes();
    return quizzes;
  }

  @override
  Future<void> deleteQuiz(String quizId) async {
    await localDataSource.deleteQuiz(quizId);
  }

  @override
  Future<void> updateQuizStatus({
    required String quizId,
    required bool isActive,
  }) async {
    await localDataSource.updateQuizStatus(quizId: quizId, isActive: isActive);
  }
}
