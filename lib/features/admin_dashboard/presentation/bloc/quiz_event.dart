import 'package:equatable/equatable.dart';
import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

class GetAllQuizzesEvent extends QuizEvent {}

class AddQuizEvent extends QuizEvent {
  final QuizEntity quiz;

  const AddQuizEvent(this.quiz);

  @override
  List<Object?> get props => [quiz];
}

class DeleteQuizEvent extends QuizEvent {
  final String quizId;

  const DeleteQuizEvent(this.quizId);

  @override
  List<Object?> get props => [quizId];
}

class ToggleQuizStatusEvent extends QuizEvent {
  final String quizId;
  final bool isActive;

  const ToggleQuizStatusEvent({required this.quizId, required this.isActive});
  @override
  List<Object?> get props => [quizId, isActive];
}
