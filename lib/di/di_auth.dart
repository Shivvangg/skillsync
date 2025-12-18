import 'package:get_it/get_it.dart';
import 'package:skillsync/config/local_storage/local_storage.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/core/network/network_services_api.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_local_datasource.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_local_datasource_impl.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_remote_datasource.dart';
import 'package:skillsync/feature/auth/data/datasources/auth_remote_datasource_impl.dart';
import 'package:skillsync/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:skillsync/feature/auth/domain/repositories/auth_repository.dart';
import 'package:skillsync/feature/auth/domain/usecases/get_current_user.dart';
import 'package:skillsync/feature/auth/domain/usecases/login_usecase.dart';
import 'package:skillsync/feature/auth/domain/usecases/logout_usecase.dart';
import 'package:skillsync/feature/auth/domain/usecases/signup_usecase.dart';
import 'package:skillsync/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

class AuthModule {
  static Future<void> init(GetIt sl) async {
    
    // Register external dependencies if not already registered
    if (!sl.isRegistered<LocalStorage>()) {
      sl.registerLazySingleton<LocalStorage>(() => LocalStorage());
    }
    
    if (!sl.isRegistered<BaseApiServices>()) {
      sl.registerLazySingleton<BaseApiServices>(
        () => NetworkServicesApi(sl<SessionController>()),
      );
    }

    // Data sources
    sl.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(
        localStorage: sl(),
      ),
    );

    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        apiServices: sl(),
        localStorage: sl(),
        baseUrl: 'http://localhost:5000/api',
      ),
    );

    // Repository
    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: sl(),
        localDataSource: sl(),
      ),
    );

    // Use cases
    sl.registerLazySingleton(() => LoginUsecase(sl()));
    sl.registerLazySingleton(() => SignupUsecase(sl()));
    sl.registerLazySingleton(() => LogoutUsecase(sl()));
    sl.registerLazySingleton(() => GetCurrentUserUsecase(sl()));

    // BLoC
    sl.registerFactory(
      () => AuthBloc(
        loginUsecase: sl(),
        signupUsecase: sl(),
        logoutUsecase: sl(),
        getCurrentUserUsecase: sl(),
      ),
    );
  }

  // static void dispose(GetIt sl) {
  //   // Dispose of any resources if needed
  // }
}