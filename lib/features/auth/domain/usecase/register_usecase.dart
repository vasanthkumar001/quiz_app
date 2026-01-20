import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/features/auth/domain/entity/user_entity.dart';
import 'package:quiz_app/features/auth/domain/repository/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository authRepository;
  const RegisterUseCase(this.authRepository);

  Future<User?> call({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) {
    return authRepository.register(
      name: name,
      email: email,
      password: password,
      role: role,
    );
  }
}
