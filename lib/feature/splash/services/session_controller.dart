import 'package:flutter/foundation.dart';
import 'package:skillsync/config/local_storage/local_storage.dart';

class SessionController {
  final LocalStorage localStorage;
  bool isLogin = false;

  SessionController({required this.localStorage});

  /// Saves the authentication token
  Future<void> saveToken(String token) async {
    if (token.isEmpty) {
      if (kDebugMode) {
        print('Attempted to save empty token');
      }
      return;
    }
    
    await localStorage.saveToken(token);
    isLogin = true;
    
    if (kDebugMode) {
      print('Token saved successfully');
    }
  }

  /// Retrieves the authentication token if available
  /// Returns the token if it exists, null otherwise
  Future<String?> getToken() async {
    try {
      final token = await localStorage.getToken();
      
      if (token == null || token.isEmpty) {
        if (kDebugMode) {
          print('No token found in local storage');
        }
        isLogin = false;
        return null;
      }
      
      isLogin = true;
      return token;
      
    } catch (e) {
      if (kDebugMode) {
        print('Error getting token: $e');
      }
      isLogin = false;
      return null;
    }
  }

  /// Clears all session data
  Future<void> clearSession() async {
    await localStorage.clearAll();
    isLogin = false;
    
    if (kDebugMode) {
      print('Session cleared');
    }
  }
}
