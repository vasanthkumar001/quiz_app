import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/features/auth/data/model/user_model.dart';

class User {
  final int id;
  final String name;
  final String email;
  final String password;
  final UserRole role;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.password,
  });
}

extension UserEntityMapper on User {
  UserModel toModel() {
    return UserModel(
      id: id,
      name: name,
      email: email,
      role: role,
      password: password,
    );
  }
}
