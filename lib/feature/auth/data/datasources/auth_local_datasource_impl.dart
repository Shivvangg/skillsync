import 'dart:convert';

import 'package:skillsync/config/local_storage/local_storage.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_local_datasource.dart';
import 'package:skillsync/feature/auth/data/models/user_model.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage localStorage;

  AuthLocalDataSourceImpl({required this.localStorage});

  @override
  Future<void> storeUser(UserModel user) async {
    await localStorage.saveToken(user.token);
    await localStorage.saveUserData(jsonEncode(user.toJson()));
  }

  @override
  Future<String?> getStoredToken() async {
    return await localStorage.getToken();
  }

  @override
  Future<UserModel?> getStoredUser() async {
    final userJson = await localStorage.getUserData();
    if (userJson == null) return null;

    try {
      final userData = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userData);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearAuthData() async {
    await localStorage.clearAll();
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await getStoredToken();
    return token != null && token.isNotEmpty;
  }
}