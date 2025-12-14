import 'dart:convert';

import 'package:skillsync/config/local_storage/local_storage.dart';
import 'package:skillsync/core/data/response/api_response.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:skillsync/feature/auth/data/models/user_model.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final BaseApiServices apiServices;
  final LocalStorage localStorage;
  final String baseUrl;

  AuthRemoteDataSourceImpl({
    required this.apiServices,
    required this.localStorage,
    required this.baseUrl,
  });

  @override
  Future<ApiResponse<UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final data = {'email': email, 'password': password};

      final response = await apiServices.postApi(
        '$baseUrl/users/login',
        jsonEncode(data),
      );

      if (response != null) {
        final user = UserModel.fromJson(response);
        return ApiResponse.completed(user);
      } else {
        return ApiResponse.error('Login failed');
      }
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  @override
  Future<ApiResponse<UserModel>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final data = {
        'name': name,
        'email': email,
        'password': password,
      };

      final response = await apiServices.postApi(
        '$baseUrl/users/register',
        jsonEncode(data),
      );

      if (response != null) {
        final user = UserModel.fromJson(response);
        return ApiResponse.completed(user);
      } else {
        return ApiResponse.error('Signup failed');
      }
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  @override
  Future<ApiResponse<void>> logout() async {
    try {
      await localStorage.clearToken();
      return ApiResponse.completed(null);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  @override
  Future<ApiResponse<UserModel>> getCurrentUser() async {
    try {
      final token = await localStorage.getToken();
      if (token == null) {
        return ApiResponse.error('No token found');
      }

      final response = await apiServices.getApi(
        '$baseUrl/auth/me?token=$token',
      );

      if (response != null && response['user'] != null) {
        final user = UserModel.fromJson(response['user']);
        return ApiResponse.completed(user);
      } else {
        return ApiResponse.error('Failed to get current user');
      }
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
