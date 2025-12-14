import 'package:equatable/equatable.dart';
import 'package:skillsync/feature/home/domain/entities/home_summary_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final HomeSummaryEntity summary;

  const HomeLoaded(this.summary);

  @override
  List<Object?> get props => [summary];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
