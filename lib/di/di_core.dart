import 'package:get_it/get_it.dart';
import 'package:skillsync/di/di_auth.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

final GetIt sl = GetIt.instance;

class DependencyInjection {
  static Future<void> init() async {
    // Initialize modules
    await AuthModule.init(sl);

    // Core services
    if (!sl.isRegistered<SessionController>()) {
      sl.registerLazySingleton<SessionController>(
        () => SessionController(localStorage: sl()),
      );
    }

    // Add other feature modules here
    // await ProfileModule.init(sl);
    // await HomeModule.init(sl);
  }

  // static void dispose() {
  //   AuthModule.dispose(sl);
  //   // Dispose other modules
  //   sl.reset();
  // }
}