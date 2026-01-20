// domain/usecase/update_quiz_status_usecase.dart
import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';

class UpdateQuizStatusUseCase {
  final QuizRepository repository;

  UpdateQuizStatusUseCase(this.repository);

  Future<void> call({required String quizId, required bool isActive}) {
    return repository.updateQuizStatus(quizId: quizId, isActive: isActive);
  }
}
