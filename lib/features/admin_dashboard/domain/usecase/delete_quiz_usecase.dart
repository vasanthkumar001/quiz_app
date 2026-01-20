import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';

class DeleteQuizUseCase {
  final QuizRepository repository;

  DeleteQuizUseCase(this.repository);

  Future<void> call(String quizId) async {
    return repository.deleteQuiz(quizId);
  }
}
