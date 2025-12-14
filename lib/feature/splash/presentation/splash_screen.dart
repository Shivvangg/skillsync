import 'package:flutter/material.dart';
import 'package:skillsync/feature/splash/services/splash_services.dart';

class SplashScreen extends StatefulWidget {
  static final String routeName = 'splashScreen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashServices _splashServices = SplashServices();

  @override
  void initState() {
    super.initState();
    _splashServices.isLogin(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(9, 2, 18, 1),
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 200,
            height: 200,
            child: Image.asset('assets/logo/splash-logo.jpeg', fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
