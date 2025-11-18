import 'dart:async';
import 'package:flow/features/home/presentation/datasources/home_repository.dart'
    show HomeRepository;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;
  StreamSubscription<dynamic>? _homeStatsSubscription;

  HomeBloc({required this.homeRepository}) : super(const HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<WatchHomeDataStarted>(_onWatchHomeDataStarted);
    on<RefreshHomeData>(_onRefreshHomeData);
  }

  /// Load home stats once from Firebase
  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    final result = await homeRepository.getHomeStats();

    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (stats) => emit(HomeLoaded(
        activeRemindersCount: stats['activeCount'] ?? 0,
        completedRemindersCount: stats['completedCount'] ?? 0,
        pendingRemindersCount: stats['pendingCount'] ?? 0,
        overdueRemindersCount: stats['overdueCount'] ?? 0,
      )),
    );
  }

  /// Watch home stats in real-time from Firebase
  Future<void> _onWatchHomeDataStarted(
    WatchHomeDataStarted event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    // Cancel previous subscription if any
    await _homeStatsSubscription?.cancel();

    // Watch home stats
    _homeStatsSubscription = homeRepository.watchHomeStats().listen(
      (result) {
        result.fold(
          (failure) => emit(HomeError(failure.message)),
          (stats) => emit(HomeLoaded(
            activeRemindersCount: stats['activeCount'] ?? 0,
            completedRemindersCount: stats['completedCount'] ?? 0,
            pendingRemindersCount: stats['pendingCount'] ?? 0,
            overdueRemindersCount: stats['overdueCount'] ?? 0,
          )),
        );
      },
      onError: (error) {
        emit(HomeError(error.toString()));
      },
    );
  }

  /// Refresh home data
  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    final result = await homeRepository.getHomeStats();

    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (stats) => emit(HomeLoaded(
        activeRemindersCount: stats['activeCount'] ?? 0,
        completedRemindersCount: stats['completedCount'] ?? 0,
        pendingRemindersCount: stats['pendingCount'] ?? 0,
        overdueRemindersCount: stats['overdueCount'] ?? 0,
      )),
    );
  }

  @override
  Future<void> close() {
    _homeStatsSubscription?.cancel();
    return super.close();
  }
}
