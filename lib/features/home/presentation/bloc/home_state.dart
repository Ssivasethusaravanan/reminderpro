import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final int activeRemindersCount;
  final int completedRemindersCount;
  final int pendingRemindersCount;
  final int overdueRemindersCount;

  const HomeLoaded({
    required this.activeRemindersCount,
    required this.completedRemindersCount,
    required this.pendingRemindersCount,
    required this.overdueRemindersCount,
  });

  @override
  List<Object?> get props => [
        activeRemindersCount,
        completedRemindersCount,
        pendingRemindersCount,
        overdueRemindersCount,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
