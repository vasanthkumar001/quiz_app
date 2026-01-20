import 'package:quiz_app/features/auth/domain/repository/auth_repository.dart';

class LogOutUseCase {
  final AuthRepository authRepository;
  const LogOutUseCase(this.authRepository);

  Future<void> call() {
    return authRepository.logOut();
  }
}
