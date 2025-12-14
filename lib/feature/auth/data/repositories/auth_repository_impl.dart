import 'package:skillsync/core/utils/enums.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_local_datasource.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:skillsync/feature/auth/domain/entities/user.dart';
import 'package:skillsync/feature/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<User> login({required String email, required String password}) async {
    final response = await remoteDataSource.login(
      email: email,
      password: password,
    );

    if (response.status == Status.completed && response.data != null) {
      await localDataSource.storeUser(response.data!);
      return response.data!;
    } else {
      throw Exception(response.message ?? 'Login failed');
    }
  }

  @override
  Future<User> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await remoteDataSource.signUp(
      name: name,
      email: email,
      password: password,
    );

    if (response.status == Status.completed && response.data != null) {
      await localDataSource.storeUser(response.data!);
      return response.data!;
    } else {
      throw Exception(response.message ?? 'Signup failed');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
      // Even if remote logout fails, clear local data
    } catch (e) {
      // Log error but continue with local cleanup
    } finally {
      await localDataSource.clearAuthData();
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    // First try to get from local storage
    final localUser = await localDataSource.getStoredUser();
    if (localUser != null) {
      return localUser;
    }

    // If not found locally, try remote
    try {
      final response = await remoteDataSource.getCurrentUser();
      if (response.status == Status.completed && response.data != null) {
        return response.data!;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await localDataSource.isLoggedIn();
  }
}