import 'package:skillsync/feature/auth/domain/entities/user.dart';
import 'package:skillsync/feature/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUsecase {
  final AuthRepository repository;

  GetCurrentUserUsecase(this.repository);

  Future<User?> call() async {
    return await repository.getCurrentUser();
  }
}
