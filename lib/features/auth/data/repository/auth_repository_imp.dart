import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/features/auth/data/data_source/auth_user_local_ds.dart';
import 'package:quiz_app/features/auth/data/model/user_model.dart';
import 'package:quiz_app/features/auth/domain/entity/user_entity.dart';
import 'package:quiz_app/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImp extends AuthRepository {
  final AuthUserLocalDs local;
  AuthRepositoryImp({required this.local});

  @override
  Future<User?> login({
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final UserModel? res = await local.getUserByEmail(email);
    if (res == null) {
      return null;
    }
    if (res.password != password) {
      return null;
    }
    if (res.role != role) {
      return null;
    }
    return res.toEntity();
  }

  @override
  Future<User?> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final userModel = UserModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: name,
      email: email,
      role: role,
      password: password,
    );

    await local.saveUser(userModel);
    return userModel.toEntity();
  }

  @override
  Future<void> logOut() async {}
}
