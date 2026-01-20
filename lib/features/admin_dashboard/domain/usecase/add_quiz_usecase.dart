import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';
import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';

class AddQuizUseCase {
  final QuizRepository repository;

  AddQuizUseCase(this.repository);

  Future<void> call(QuizEntity quiz) async {
    return repository.addQuiz(quiz);
  }
}
