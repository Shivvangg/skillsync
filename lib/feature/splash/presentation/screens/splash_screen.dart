import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_event.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_state.dart';
import 'package:skillsync/feature/auth/presentation/screen/login_screen.dart';
import 'package:skillsync/feature/home/presentation/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // Add a small delay to show the splash screen
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Check if user is logged in
    if (mounted) {
      final authBloc = BlocProvider.of<AuthBloc>(context);
      authBloc.add(const AuthCheckRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => HomeScreen(
                  onCreateProject: () {
                    // TODO: Implement create project navigation
                    debugPrint('Create project tapped');
                  },
                  onFindProjects: () {
                    // TODO: Implement find projects navigation
                    debugPrint('Find projects tapped');
                  },
                  onViewAllProjects: () {
                    // TODO: Implement view all projects navigation
                    debugPrint('View all projects tapped');
                  },
                  onViewAllTasks: () {
                    // TODO: Implement view all tasks navigation
                    debugPrint('View all tasks tapped');
                  },
                  onAvailabilityChanged: (String value) {
                    // Handle availability change
                    debugPrint('Availability changed to: $value');
                  },
                ),
              ),
            );
          } else if (state is AuthUnauthenticated) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          }
        },
        child: const Center(
          child: FlutterLogo(size: 100),
        ),
      ),
    );
  }
}
