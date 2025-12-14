import 'package:dartz/dartz.dart';
import 'package:skillsync/core/error/failures.dart';
import 'package:skillsync/feature/home/domain/repositories/home_repository.dart';

class UpdateUserAvailability {
  final HomeRepository repository;

  UpdateUserAvailability(this.repository);

  Future<Either<Failure, void>> call(String availability) async {
    return await repository.updateUserAvailability(availability);
  }
}
