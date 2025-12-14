import 'package:dartz/dartz.dart';
import 'package:skillsync/core/error/failures.dart';
import 'package:skillsync/feature/home/domain/entities/home_summary_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, HomeSummaryEntity>> getHomeSummary();
  Future<Either<Failure, void>> updateUserAvailability(String availability);
}
