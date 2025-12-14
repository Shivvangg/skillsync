// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:skillsync/core/error/failures.dart';
import 'package:skillsync/feature/home/domain/usecases/get_home_summary_usecase.dart';
import 'package:skillsync/feature/home/domain/usecases/update_user_availability_usecase.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_event.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeSummary getHomeSummary;
  final UpdateUserAvailability updateUserAvailability;

  HomeBloc({
    required this.getHomeSummary,
    required this.updateUserAvailability,
  }) : super(HomeInitial()) {
    on<HomeStarted>(_onHomeStarted);
    on<HomeRefreshRequested>(_onRefreshRequested);
    on<HomeAvailabilityChanged>(_onAvailabilityChanged);
  }

  Future<void> _onHomeStarted(
    HomeStarted event,
    Emitter<HomeState> emit,
  ) async {
    await _loadSummary(emit);
  }

  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    await _loadSummary(emit);
  }

  Future<void> _onAvailabilityChanged(
    HomeAvailabilityChanged event,
    Emitter<HomeState> emit,
  ) async {
    final result = await updateUserAvailability(event.availability);
    
    await result.fold(
      (failure) async {
        emit(HomeError(_mapFailureToMessage(failure)));
        // Re-emit the current state to restore the UI
        if (state is HomeLoaded) {
          emit(state);
        }
      },
      (_) => _loadSummary(emit),
    );
  }

  Future<void> _loadSummary(Emitter<HomeState> emit) async {
    emit(HomeLoading());
    
    final result = await getHomeSummary();
    
    result.fold(
      (failure) {
        emit(HomeError(_mapFailureToMessage(failure)));
      },
      (summary) {
        emit(HomeLoaded(summary));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return 'Server error: ${failure.message}';
    } else if (failure is NetworkFailure) {
      return 'Network error: ${failure.message}';
    } else {
      return 'An unexpected error occurred';
    }
  }
}
