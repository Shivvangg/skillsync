import 'package:get_it/get_it.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/home/data/datasources/home_remote_data_source.dart';
import 'package:skillsync/feature/home/data/repositories/home_repository_impl.dart';
import 'package:skillsync/feature/home/domain/repositories/home_repository.dart';
import 'package:skillsync/feature/home/domain/usecases/get_home_summary_usecase.dart';
import 'package:skillsync/feature/home/domain/usecases/update_user_availability_usecase.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_bloc.dart';

class HomeModule {
  static Future<void> init(GetIt sl) async {
    // Data sources
    sl.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(sl<BaseApiServices>()),
    );

    // Repository
    sl.registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(remoteDataSource: sl()),
    );

    // Use cases
    sl.registerLazySingleton(() => GetHomeSummary(sl()));
    sl.registerLazySingleton(() => UpdateUserAvailability(sl()));

    // Bloc
    sl.registerFactory(
      () => HomeBloc(
        getHomeSummary: sl(),
        updateUserAvailability: sl(),
      ),
    );
  }

  // static void dispose(GetIt sl) {
  //   // Dispose any resources if needed
  //   sl<HomeBloc>().close();
  // }
}
