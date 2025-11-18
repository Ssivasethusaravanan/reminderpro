import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadHomeData extends HomeEvent {
  const LoadHomeData();
}

class WatchHomeDataStarted extends HomeEvent {
  const WatchHomeDataStarted();
}

class RefreshHomeData extends HomeEvent {
  const RefreshHomeData();
}
