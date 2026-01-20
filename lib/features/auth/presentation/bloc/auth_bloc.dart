import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/features/auth/domain/usecase/log_out_usecase.dart';
import 'package:quiz_app/features/auth/domain/usecase/login_usecase.dart';
import 'package:quiz_app/features/auth/domain/usecase/register_usecase.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogOutUseCase logOutUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logOutUseCase,
  }) : super(AuthInitialState()) {
    on<AuthLoginEvent>(_onLogin);
    on<AuthRegistrationEvent>(_onRegister);
    on<AuthLogoutEvent>(_onLogout);
  }

  /// login
  Future<void> _onLogin(AuthLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final user = await loginUseCase(
        email: event.email,
        password: event.password,
        role: event.role,
      );
      if (user != null) {
        emit(AuthAuthenticatedState(user: user));
        return;
      }
      emit(AuthFailedState(message: "Invalid credentials"));
    } catch (e) {
      emit(AuthFailedState(message: e.toString()));
    }
  }

  /// register
  Future<void> _onRegister(
    AuthRegistrationEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    try {
      final user = await registerUseCase(
        name: event.name,
        email: event.email,
        password: event.password,
        role: event.role,
      );
      if (user != null) {
        // emit(AuthAuthenticatedState(user: user));
        emit(AuthRegistrationState());
        return;
      }
      emit(AuthFailedState(message: "User already exists"));
    } catch (e) {
      emit(AuthFailedState(message: e.toString()));
    }
  }

  /// logout
  Future<void> _onLogout(AuthLogoutEvent event, Emitter<AuthState> emit) async {
    logOutUseCase();
    emit(AuthInitialState());
  }
}
