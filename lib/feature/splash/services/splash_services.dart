import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:skillsync/di/di_core.dart';
import 'package:skillsync/feature/auth/presentation/screen/login_screen.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

class SplashServices {
  void isLogin(BuildContext context) {
    final sessionController = sl<SessionController>();

    sessionController
        .getUserFromPreference()
        .then((value) {
          if (sessionController.isLogin) {
            // Timer(
            //   Duration(seconds: 3),
            //   () => context.goNamed('/home'),
            // );
          } else {
            Timer(
              Duration(seconds: 3),
              () => context.goNamed(LoginScreen.routeName),
            );
          }
        })
        .onError((error, stackTrace) {
          Timer(
            Duration(seconds: 3),
            () => context.goNamed(LoginScreen.routeName),
          );
        });
  }
}
