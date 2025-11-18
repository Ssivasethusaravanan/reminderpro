import 'package:equatable/equatable.dart';
import '../../domain/entities/reminder.dart';

abstract class ReminderState extends Equatable {
  const ReminderState();

  @override
  List<Object?> get props => [];
}

class ReminderInitial extends ReminderState {
  const ReminderInitial();
}

class ReminderLoading extends ReminderState {
  const ReminderLoading();
}

class ReminderLoaded extends ReminderState {
  final List<Reminder> reminders;

  const ReminderLoaded(this.reminders);

  @override
  List<Object?> get props => [reminders];
}

class ReminderCreating extends ReminderState {
  const ReminderCreating();
}

class ReminderCreated extends ReminderState {
  final String reminderId;

  const ReminderCreated(this.reminderId);

  @override
  List<Object?> get props => [reminderId];
}

class ReminderUpdating extends ReminderState {
  const ReminderUpdating();
}

class ReminderUpdated extends ReminderState {
  const ReminderUpdated();
}

class ReminderDeleting extends ReminderState {
  const ReminderDeleting();
}

class ReminderDeleted extends ReminderState {
  const ReminderDeleted();
}

class ReminderError extends ReminderState {
  final String message;

  const ReminderError(this.message);

  @override
  List<Object?> get props => [message];
}
