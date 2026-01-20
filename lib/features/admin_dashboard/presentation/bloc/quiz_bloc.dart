import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/add_quiz_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/delete_quiz_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/get_all_quizzes_usecase.dart';
import 'package:quiz_app/features/admin_dashboard/domain/usecase/update_quiz_status_usecase.dart';

import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final AddQuizUseCase addQuizUseCase;
  final GetAllQuizzesUseCase getAllQuizzesUseCase;
  final DeleteQuizUseCase deleteQuizUseCase;
  final UpdateQuizStatusUseCase updateQuizStatusUseCase;

  QuizBloc({
    required this.addQuizUseCase,
    required this.getAllQuizzesUseCase,
    required this.deleteQuizUseCase,
    required this.updateQuizStatusUseCase,
  }) : super(QuizInitial()) {
    on<GetAllQuizzesEvent>(_onGetAllQuizzes);
    on<AddQuizEvent>(_onAddQuiz);
    on<DeleteQuizEvent>(_onDeleteQuiz);
    on<ToggleQuizStatusEvent>(_onToggleQuizStatus);
  }

  Future<void> _onGetAllQuizzes(
    GetAllQuizzesEvent event,
    Emitter<QuizState> emit,
  ) async {
    emit(QuizLoading());
    try {
      final quizzes = await getAllQuizzesUseCase();
      emit(QuizUploaded(quizzes));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  Future<void> _onAddQuiz(AddQuizEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      await addQuizUseCase(event.quiz);
      final quizzes = await getAllQuizzesUseCase();
      emit(QuizLoaded(quizzes));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  Future<void> _onDeleteQuiz(
    DeleteQuizEvent event,
    Emitter<QuizState> emit,
  ) async {
    try {
      await deleteQuizUseCase(event.quizId);
      final quizzes = await getAllQuizzesUseCase();
      emit(QuizLoaded(quizzes));
      // emit(QuizInitial());
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  Future<void> _onToggleQuizStatus(
    ToggleQuizStatusEvent event,
    Emitter<QuizState> emit,
  ) async {
    try {
      await updateQuizStatusUseCase(
        quizId: event.quizId,
        isActive: event.isActive,
      );

      final quizzes = await getAllQuizzesUseCase();
      emit(QuizLoaded(quizzes));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }
}
