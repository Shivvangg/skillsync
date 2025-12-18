import 'package:get_it/get_it.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/core/network/network_services_api.dart';
import 'package:skillsync/di/di_auth.dart';
import 'package:skillsync/di/di_home.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

final GetIt sl = GetIt.instance;

class DependencyInjection {
  static Future<void> init() async {
    // Register core services
    if (!sl.isRegistered<SessionController>()) {
      sl.registerLazySingleton<SessionController>(
        () => SessionController(localStorage: sl()),
      );
    }
    
    if (!sl.isRegistered<BaseApiServices>()) {
      sl.registerLazySingleton<BaseApiServices>(
        () => NetworkServicesApi(sl<SessionController>()),
      );
    }

    // Initialize modules
    await AuthModule.init(sl);


    // Initialize Home module
    await HomeModule.init(sl);
    
    // Add other feature modules here
    // await ProfileModule.init(sl);
  }

  // static void dispose() {
  //   AuthModule.dispose(sl);
  //   // Dispose other modules
  //   sl.reset();
  // }
}