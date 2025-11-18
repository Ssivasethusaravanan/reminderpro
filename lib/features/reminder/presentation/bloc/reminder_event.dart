import 'package:equatable/equatable.dart';
import '../../domain/entities/reminder.dart';

abstract class ReminderEvent extends Equatable {
  const ReminderEvent();

  @override
  List<Object?> get props => [];
}

class LoadReminders extends ReminderEvent {
  const LoadReminders();
}

class CreateReminderSubmitted extends ReminderEvent {
  final Reminder reminder;

  const CreateReminderSubmitted(this.reminder);

  @override
  List<Object?> get props => [reminder];
}

class UpdateReminderSubmitted extends ReminderEvent {
  final Reminder reminder;

  const UpdateReminderSubmitted(this.reminder);

  @override
  List<Object?> get props => [reminder];
}

class DeleteReminderRequested extends ReminderEvent {
  final String reminderId;

  const DeleteReminderRequested(this.reminderId);

  @override
  List<Object?> get props => [reminderId];
}

class MarkReminderCompleted extends ReminderEvent {
  final String reminderId;

  const MarkReminderCompleted(this.reminderId);

  @override
  List<Object?> get props => [reminderId];
}

class WatchRemindersStarted extends ReminderEvent {
  const WatchRemindersStarted();
}
