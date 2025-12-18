import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:skillsync/config/local_storage/local_storage.dart';
import 'package:skillsync/core/data/response/api_response.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:skillsync/feature/auth/data/models/login_response_model.dart';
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
        // Parse the response
        final loginResponse = LoginResponseModel.fromJson(response);
        
        if (loginResponse.token.isNotEmpty) {
          // Save the token to local storage
          await localStorage.saveToken(loginResponse.token);
          if (kDebugMode) {
            print('Token saved to local storage');
          }
          
          // Create a user model with the token
          final userWithToken = loginResponse.user.copyWith(token: loginResponse.token);
          return ApiResponse.completed(userWithToken);
        } else {
          return ApiResponse.error('No token received from server');
        }
      } else {
        return ApiResponse.error('Login failed: No response from server');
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
        // For signup, the response should contain user and token at the root level
        final token = response['token'] as String? ?? '';
        if (token.isNotEmpty) {
          await localStorage.saveToken(token);
        }
        final user = UserModel.fromJson(response);
        // Ensure the user model has the token
        final userWithToken = user.copyWith(token: token);
        return ApiResponse.completed(userWithToken);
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
