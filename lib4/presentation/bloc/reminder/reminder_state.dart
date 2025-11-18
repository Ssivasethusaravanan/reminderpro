// lib4/presentation/bloc/reminder/reminder_state.dart
import 'package:equatable/equatable.dart';
import '../../../domain/entities/reminder.dart';

enum ReminderStateStatus {
  initial,
  loading,
  loaded,
  error,
  creating,
  updating,
  deleting,
  success,
}

class ReminderState extends Equatable {
  final ReminderStateStatus status;
  final List<Reminder> reminders;
  final Reminder? selectedReminder;
  final String? errorMessage;
  final String? successMessage;
  final ReminderStatus? filterStatus;
  final ReminderCategory? filterCategory;
  final DateTime? filterStartDate;
  final DateTime? filterEndDate;

  const ReminderState({
    this.status = ReminderStateStatus.initial,
    this.reminders = const [],
    this.selectedReminder,
    this.errorMessage,
    this.successMessage,
    this.filterStatus,
    this.filterCategory,
    this.filterStartDate,
    this.filterEndDate,
  });

  ReminderState copyWith({
    ReminderStateStatus? status,
    List<Reminder>? reminders,
    Reminder? selectedReminder,
    String? errorMessage,
    String? successMessage,
    ReminderStatus? filterStatus,
    ReminderCategory? filterCategory,
    DateTime? filterStartDate,
    DateTime? filterEndDate,
  }) {
    return ReminderState(
      status: status ?? this.status,
      reminders: reminders ?? this.reminders,
      selectedReminder: selectedReminder ?? this.selectedReminder,
      errorMessage: errorMessage,
      successMessage: successMessage,
      filterStatus: filterStatus ?? this.filterStatus,
      filterCategory: filterCategory ?? this.filterCategory,
      filterStartDate: filterStartDate ?? this.filterStartDate,
      filterEndDate: filterEndDate ?? this.filterEndDate,
    );
  }

  ReminderState clearMessages() {
    return copyWith(
      errorMessage: null,
      successMessage: null,
    );
  }

  List<Reminder> get filteredReminders {
    var filtered = reminders;

    if (filterStatus != null) {
      filtered = filtered.where((r) => r.status == filterStatus).toList();
    }

    if (filterCategory != null) {
      filtered = filtered.where((r) => r.category == filterCategory).toList();
    }

    if (filterStartDate != null && filterEndDate != null) {
      filtered = filtered.where((r) {
        return r.dateTime.isAfter(filterStartDate!) &&
            r.dateTime.isBefore(filterEndDate!);
      }).toList();
    }

    return filtered;
  }

  @override
  List<Object?> get props => [
        status,
        reminders,
        selectedReminder,
        errorMessage,
        successMessage,
        filterStatus,
        filterCategory,
        filterStartDate,
        filterEndDate,
      ];
}
