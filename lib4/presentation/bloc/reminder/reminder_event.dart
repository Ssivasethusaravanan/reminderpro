// lib4/presentation/bloc/reminder/reminder_event.dart
import 'package:equatable/equatable.dart';
import '../../../domain/entities/reminder.dart';

abstract class ReminderEvent extends Equatable {
  const ReminderEvent();

  @override
  List<Object?> get props => [];
}

class LoadReminders extends ReminderEvent {
  final String userId;

  const LoadReminders({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class WatchReminders extends ReminderEvent {
  final String userId;

  const WatchReminders({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class CreateReminder extends ReminderEvent {
  final Reminder reminder;

  const CreateReminder({required this.reminder});

  @override
  List<Object?> get props => [reminder];
}

class UpdateReminder extends ReminderEvent {
  final Reminder reminder;

  const UpdateReminder({required this.reminder});

  @override
  List<Object?> get props => [reminder];
}

class DeleteReminder extends ReminderEvent {
  final String reminderId;

  const DeleteReminder({required this.reminderId});

  @override
  List<Object?> get props => [reminderId];
}

class SelectReminder extends ReminderEvent {
  final Reminder? reminder;

  const SelectReminder({this.reminder});

  @override
  List<Object?> get props => [reminder];
}

class MarkReminderAsCompleted extends ReminderEvent {
  final String reminderId;

  const MarkReminderAsCompleted({required this.reminderId});

  @override
  List<Object?> get props => [reminderId];
}

class FilterRemindersByStatus extends ReminderEvent {
  final ReminderStatus? status;

  const FilterRemindersByStatus({this.status});

  @override
  List<Object?> get props => [status];
}

class FilterRemindersByCategory extends ReminderEvent {
  final ReminderCategory? category;

  const FilterRemindersByCategory({this.category});

  @override
  List<Object?> get props => [category];
}

class FilterRemindersByDateRange extends ReminderEvent {
  final DateTime? startDate;
  final DateTime? endDate;

  const FilterRemindersByDateRange({
    this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [startDate, endDate];
}

class ClearFilters extends ReminderEvent {
  const ClearFilters();
}

class RefreshReminders extends ReminderEvent {
  final String userId;

  const RefreshReminders({required this.userId});

  @override
  List<Object?> get props => [userId];
}
