import 'package:skillsync/feature/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> storeUser(UserModel user);
  Future<String?> getStoredToken();
  Future<UserModel?> getStoredUser();
  Future<void> clearAuthData();
  Future<bool> isLoggedIn();
}