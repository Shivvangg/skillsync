import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skillsync/di/di_core.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_event.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_state.dart';
import 'package:skillsync/feature/auth/presentation/screen/login_screen.dart';
import 'package:skillsync/feature/auth/presentation/screen/signup_screen.dart';
import 'package:skillsync/feature/home/presentation/screens/home_screen.dart';
import 'package:skillsync/feature/splash/presentation/screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DependencyInjection.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  late final GoRouter _router = GoRouter(
    initialLocation: "/",
    routes: [
      GoRoute(
        name: 'splash',
        path: "/",
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: 'login',
        path: "/login",
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: 'signup',
        path: "/signup",
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        name: 'home',
        path: "/home",
        builder: (context, state) => HomeScreen(
          onCreateProject: () {
            debugPrint('Create project tapped');
          },
          onFindProjects: () {
            debugPrint('Find projects tapped');
          },
          onViewAllProjects: () {
            debugPrint('View all projects tapped');
          },
          onViewAllTasks: () {
            debugPrint('View all tasks tapped');
          },
          onAvailabilityChanged: (String value) {
            debugPrint('Availability changed to: $value');
          },
        ),
      ),
    ],
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      final isLoggedIn = authState is AuthAuthenticated;
      final isAuthRoute = state.matchedLocation == '/login' || 
                         state.matchedLocation == '/signup';
      
      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }
      
      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }
      
      return null;
    },
  );

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => sl<AuthBloc>()..add(const AuthCheckRequested()),
        ),
      ],
      child: Builder(
        builder: (context) {
          return BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                // Use GoRouter to navigate to home when authenticated
                _router.go('/home');
              } else if (state is AuthUnauthenticated) {
                // Navigate to login when not authenticated
                _router.go('/login');
              }
            },
            child: MaterialApp.router(
              title: 'Skill Sync',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xFF6750A4),
                  brightness: Brightness.light,
                ),
                useMaterial3: true,
                appBarTheme: const AppBarTheme(
                  centerTitle: true,
                  elevation: 0,
                ),
                inputDecorationTheme: InputDecorationTheme(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                elevatedButtonTheme: ElevatedButtonThemeData(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              routerConfig: _router,
            ),
          );
        },
      ),
    );
  }
}