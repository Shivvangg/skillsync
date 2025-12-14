import 'package:dartz/dartz.dart';
import 'package:skillsync/core/error/failures.dart';
import 'package:skillsync/feature/home/domain/entities/home_summary_entity.dart';
import 'package:skillsync/feature/home/domain/repositories/home_repository.dart';

class GetHomeSummary {
  final HomeRepository repository;

  GetHomeSummary(this.repository);

  Future<Either<Failure, HomeSummaryEntity>> call() async {
    return await repository.getHomeSummary();
  }
}
