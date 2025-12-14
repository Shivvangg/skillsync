import 'package:skillsync/feature/auth/domain/entities/user.dart';
import 'package:skillsync/feature/auth/domain/repositories/auth_repository.dart';

class SignupUsecase {
  final AuthRepository repository;

  SignupUsecase(this.repository);

  Future<User> call({
    required String name,
    required String email,
    required String password,
  }) async {
    // Business logic validation
    if (name.isEmpty) {
      throw Exception('Name cannot be empty');
    }
    if (email.isEmpty) {
      throw Exception('Email cannot be empty');
    }
    if (password.isEmpty) {
      throw Exception('Password cannot be empty');
    }
    if (!email.contains('@')) {
      throw Exception('Invalid email format');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    return await repository.signUp(
      name: name,
      email: email,
      password: password,
    );
  }
}
