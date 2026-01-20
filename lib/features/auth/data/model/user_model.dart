import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/features/auth/domain/entity/user_entity.dart';

class UserModel {
  final int id;
  final String name;
  final String email;
  final String password;
  final UserRole role;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.user,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.name,
      'password': password,
    };
  }
}

extension UserModelMapper on UserModel {
  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      role: role,
      password: password,
    );
  }
}
