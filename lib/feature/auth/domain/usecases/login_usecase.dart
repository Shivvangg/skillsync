import 'package:skillsync/feature/auth/domain/entities/user.dart';
import 'package:skillsync/feature/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<User> call({required String email, required String password}) async {
    // Add business logic validation here if needed
    if (email.isEmpty) {
      throw Exception('Email cannot be empty');
    }
    if (password.isEmpty) {
      throw Exception('Password cannot be empty');
    }
    if (!email.contains('@')) {
      throw Exception('Invalid email format');
    }

    return await repository.login(email: email, password: password);
  }
}