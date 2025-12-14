import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorage {
  static const String _authTokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';
  
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Token management
  Future<void> saveToken(String token) async {
    await _storage.write(key: _authTokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _authTokenKey);
  }

  Future<void> clearToken() async {
    await _storage.delete(key: _authTokenKey);
  }

  // User data management
  Future<void> saveUserData(String userData) async {
    await _storage.write(key: _userDataKey, value: userData);
  }

  Future<String?> getUserData() async {
    return await _storage.read(key: _userDataKey);
  }

  // Clear all auth data
  Future<void> clearAll() async {
    await Future.wait([
      _storage.delete(key: _authTokenKey),
      _storage.delete(key: _userDataKey),
    ]);
  }
}
