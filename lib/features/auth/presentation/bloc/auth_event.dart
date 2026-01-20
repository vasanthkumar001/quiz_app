import 'package:equatable/equatable.dart';
import 'package:quiz_app/core/enums/user_role.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;
  final UserRole role;
  const AuthLoginEvent({
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, role];
}

class AuthRegistrationEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final UserRole role;
  const AuthRegistrationEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [name, email, password, role];
}

class AuthLogoutEvent extends AuthEvent {}
