import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/features/auth/domain/entity/user_entity.dart';
import 'package:quiz_app/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;
  const LoginUseCase(this.authRepository);

  Future<User?> call({
    required String email,
    required String password,
    required UserRole role,
  }) {
    return authRepository.login(email: email, password: password, role: role);
  }
}
