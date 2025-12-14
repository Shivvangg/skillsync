import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:skillsync/config/local_storage/local_storage.dart';

class SessionController {
  final LocalStorage localStorage;
  bool isLogin;

  SessionController({required this.localStorage}) : isLogin = false;

  /// Saves the user's authentication token and login status
  Future<void> saveUserInPreference(String token) async {
    await localStorage.saveToken(token);
    await localStorage.saveUserData('{"isLogin": true}');
    isLogin = true;
  }

  /// Retrieves the user's authentication status
  /// Returns the token if user is logged in, null otherwise
  Future<String?> getUserFromPreference() async {
    try {
      final token = await localStorage.getToken();
      if (token == null) {
        isLogin = false;
        return null;
      }

      final userData = await localStorage.getUserData();
      if (userData != null) {
        try {
          final data = jsonDecode(userData);
          isLogin = data['isLogin'] == true;
        } catch (e) {
          isLogin = false;
        }
      } else {
        isLogin = false;
      }
      
      return isLogin ? token : null;
    } catch (e) {
      debugPrint('Error getting user from preferences: $e');
      isLogin = false;
      return null;
    }
  }

  /// Clears all user session data
  Future<void> clearSession() async {
    await localStorage.clearAll();
    isLogin = false;
  }
}
