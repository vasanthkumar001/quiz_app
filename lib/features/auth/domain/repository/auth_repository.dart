import 'package:quiz_app/core/enums/user_role.dart';

import '../entity/user_entity.dart';

abstract class AuthRepository {
  Future<User?> login({
    required String email,
    required String password,
    required UserRole role,
  });
  Future<User?> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  });
  Future<void> logOut();
}
