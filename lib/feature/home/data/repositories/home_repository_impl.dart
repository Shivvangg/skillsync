import 'package:dartz/dartz.dart';
import 'package:skillsync/core/error/failures.dart';
import 'package:skillsync/feature/home/data/datasources/home_remote_data_source.dart';
import 'package:skillsync/feature/home/domain/entities/home_summary_entity.dart';
import 'package:skillsync/feature/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, HomeSummaryEntity>> getHomeSummary() async {
    try {
      final results = await Future.wait<dynamic>([
        remoteDataSource.getUserProfile(),
        remoteDataSource.getUserProjects(),
        remoteDataSource.getUserPendingTasks(),
        remoteDataSource.getPendingJoinRequestsCount(),
      ], eagerError: true);

      final userData = results[0] as Map<String, dynamic>;
      final projects = results[1] as List<dynamic>;
      final tasks = results[2] as List<dynamic>;
      final pendingRequestsCount = results[3] as int;

      return Right(HomeSummaryEntity(
        userId: userData['_id'] ?? userData['id'] ?? '',
        userName: userData['name'] ?? '',
        userEmail: userData['email'] ?? '',
        userAvatarUrl: userData['avatarUrl'],
        userStatus: userData['status'] ?? 'active',
        pendingTasksCount: tasks.length,
        pendingJoinRequestsCount: pendingRequestsCount,
        activeProjectsCount: projects.length,
      ));
    } catch (e) {
      return Left(const ServerFailure('Failed to load home summary'));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserAvailability(String availability) async {
    try {
      await remoteDataSource.updateUserAvailability(availability);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to update availability: $e'));
    }
  }
}
