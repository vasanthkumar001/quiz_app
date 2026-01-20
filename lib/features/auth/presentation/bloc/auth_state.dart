import 'package:equatable/equatable.dart';
import 'package:quiz_app/features/auth/domain/entity/user_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthRegistrationState extends AuthState {}

class AuthAuthenticatedState extends AuthState {
  final User user;

  const AuthAuthenticatedState({required this.user});

  @override
  List<Object?> get props => [user];
}

class AuthFailedState extends AuthState {
  final String message;
  const AuthFailedState({required this.message});
  @override
  List<Object?> get props => [message];
}
