import 'package:skillsync/core/data/response/api_response.dart';
import 'package:skillsync/feature/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResponse<UserModel>> login({
    required String email,
    required String password,
  });

  Future<ApiResponse<UserModel>> signUp({
    required String name,
    required String email,
    required String password,
  });

  Future<ApiResponse<void>> logout();
  Future<ApiResponse<UserModel>> getCurrentUser();
}