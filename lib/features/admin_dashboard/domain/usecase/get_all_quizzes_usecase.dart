import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';
import 'package:quiz_app/features/admin_dashboard/domain/repository/quiz_repository.dart';

class GetAllQuizzesUseCase {
  final QuizRepository repository;

  GetAllQuizzesUseCase(this.repository);

  Future<List<QuizEntity>> call() async {
    return repository.getAllQuizzes();
  }
}
