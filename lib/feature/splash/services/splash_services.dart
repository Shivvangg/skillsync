import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:skillsync/di/di_core.dart';
import 'package:skillsync/feature/auth/presentation/screen/login_screen.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

class SplashServices {
  Future<void> isLogin(BuildContext context) async {
    final sessionController = sl<SessionController>();

    try {
      final token = await sessionController.getToken();
      
      if (sessionController.isLogin && token != null) {
        if (kDebugMode) {
          print('User is logged in, token found');
        }
        // Navigate to home after 3 seconds
        Timer(
          Duration(seconds: 3),
          () => context.go('/home'),
        );
      } else {
        if (kDebugMode) {
          print('User is not logged in, redirecting to login');
        }
        Timer(
          Duration(seconds: 3),
          () => context.go(LoginScreen.routeName),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking login status: $e');
      }
      Timer(
        Duration(seconds: 3),
        () => context.go(LoginScreen.routeName),
      );
    }
  }
}
