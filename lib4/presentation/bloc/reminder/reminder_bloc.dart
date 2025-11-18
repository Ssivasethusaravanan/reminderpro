// lib4/presentation/bloc/reminder/reminder_event.dart
import 'dart:async';
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flow/core/constance/app_strings.dart';
import 'package:flow/domain/entities/reminder.dart';
import 'package:flow/domain/repositories/reminder_repository.dart'
    show ReminderRepository;
import 'package:flow/presentation/bloc/reminder/reminder_event.dart'
    show
        ClearFilters,
        CreateReminder,
        DeleteReminder,
        FilterRemindersByCategory,
        FilterRemindersByDateRange,
        FilterRemindersByStatus,
        LoadReminders,
        MarkReminderAsCompleted,
        RefreshReminders,
        ReminderEvent,
        SelectReminder,
        UpdateReminder,
        WatchReminders;
import 'package:flow/presentation/bloc/reminder/reminder_state.dart'
    show ReminderState, ReminderStateStatus;

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  final ReminderRepository _reminderRepository;
  StreamSubscription? _reminderSubscription;

  ReminderBloc({required ReminderRepository reminderRepository})
      : _reminderRepository = reminderRepository,
        super(const ReminderState()) {
    on<LoadReminders>(_onLoadReminders);
    on<WatchReminders>(_onWatchReminders);
    on<CreateReminder>(_onCreateReminder);
    on<UpdateReminder>(_onUpdateReminder);
    on<DeleteReminder>(_onDeleteReminder);
    on<SelectReminder>(_onSelectReminder);
    on<MarkReminderAsCompleted>(_onMarkReminderAsCompleted);
    on<FilterRemindersByStatus>(_onFilterByStatus);
    on<FilterRemindersByCategory>(_onFilterByCategory);
    on<FilterRemindersByDateRange>(_onFilterByDateRange);
    on<ClearFilters>(_onClearFilters);
    on<RefreshReminders>(_onRefreshReminders);
  }

  Future<void> _onLoadReminders(
    LoadReminders event,
    Emitter<ReminderState> emit,
  ) async {
    emit(state.copyWith(status: ReminderStateStatus.loading));

    final result = await _reminderRepository.getReminders(event.userId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (reminders) => emit(state.copyWith(
        status: ReminderStateStatus.loaded,
        reminders: reminders,
      )),
    );
  }

  Future<void> _onWatchReminders(
    WatchReminders event,
    Emitter<ReminderState> emit,
  ) async {
    await _reminderSubscription?.cancel();

    emit(state.copyWith(status: ReminderStateStatus.loading));

    _reminderSubscription =
        _reminderRepository.watchReminders(event.userId).listen(
      (reminders) {
        add(LoadReminders(userId: event.userId));
      },
      onError: (error) {
        emit(state.copyWith(
          status: ReminderStateStatus.error,
          errorMessage: error.toString(),
        ));
      },
    );
  }

  Future<void> _onCreateReminder(
    CreateReminder event,
    Emitter<ReminderState> emit,
  ) async {
    emit(state.copyWith(status: ReminderStateStatus.creating));

    final result = await _reminderRepository.createReminder(event.reminder);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (id) {
        final updatedReminders = List<Reminder>.from(state.reminders)
          ..add(event.reminder.copyWith(id: id));

        emit(state.copyWith(
          status: ReminderStateStatus.success,
          reminders: updatedReminders,
          successMessage: AppStrings.reminderAdded,
        ));
      },
    );
  }

  Future<void> _onUpdateReminder(
    UpdateReminder event,
    Emitter<ReminderState> emit,
  ) async {
    emit(state.copyWith(status: ReminderStateStatus.updating));

    final result = await _reminderRepository.updateReminder(event.reminder);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (_) {
        final updatedReminders = state.reminders.map((r) {
          return r.id == event.reminder.id ? event.reminder : r;
        }).toList();

        emit(state.copyWith(
          status: ReminderStateStatus.success,
          reminders: updatedReminders,
          successMessage: AppStrings.reminderUpdated,
        ));
      },
    );
  }

  Future<void> _onDeleteReminder(
    DeleteReminder event,
    Emitter<ReminderState> emit,
  ) async {
    emit(state.copyWith(status: ReminderStateStatus.deleting));

    final result = await _reminderRepository.deleteReminder(event.reminderId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (_) {
        final updatedReminders =
            state.reminders.where((r) => r.id != event.reminderId).toList();

        emit(state.copyWith(
          status: ReminderStateStatus.success,
          reminders: updatedReminders,
          successMessage: AppStrings.reminderDeleted,
        ));
      },
    );
  }

  void _onSelectReminder(
    SelectReminder event,
    Emitter<ReminderState> emit,
  ) {
    emit(state.copyWith(selectedReminder: event.reminder));
  }

  Future<void> _onMarkReminderAsCompleted(
    MarkReminderAsCompleted event,
    Emitter<ReminderState> emit,
  ) async {
    emit(state.copyWith(status: ReminderStateStatus.updating));

    final result = await _reminderRepository.markReminderAsCompleted(
      event.reminderId,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (_) {
        final updatedReminders = state.reminders.map((r) {
          if (r.id == event.reminderId) {
            return r.copyWith(status: ReminderStatus.completed);
          }
          return r;
        }).toList();

        emit(state.copyWith(
          status: ReminderStateStatus.success,
          reminders: updatedReminders,
          successMessage: AppStrings.reminderCompleted,
        ));
      },
    );
  }

  void _onFilterByStatus(
    FilterRemindersByStatus event,
    Emitter<ReminderState> emit,
  ) {
    emit(state.copyWith(
      filterStatus: event.status,
      status: ReminderStateStatus.loaded,
    ));
  }

  void _onFilterByCategory(
    FilterRemindersByCategory event,
    Emitter<ReminderState> emit,
  ) {
    emit(state.copyWith(
      filterCategory: event.category,
      status: ReminderStateStatus.loaded,
    ));
  }

  void _onFilterByDateRange(
    FilterRemindersByDateRange event,
    Emitter<ReminderState> emit,
  ) {
    emit(state.copyWith(
      filterStartDate: event.startDate,
      filterEndDate: event.endDate,
      status: ReminderStateStatus.loaded,
    ));
  }

  void _onClearFilters(
    ClearFilters event,
    Emitter<ReminderState> emit,
  ) {
    emit(state.copyWith(
      filterStatus: null,
      filterCategory: null,
      filterStartDate: null,
      filterEndDate: null,
      status: ReminderStateStatus.loaded,
    ));
  }

  Future<void> _onRefreshReminders(
    RefreshReminders event,
    Emitter<ReminderState> emit,
  ) async {
    final result = await _reminderRepository.getReminders(event.userId);

    result.fold(
      (failure) => emit(state.copyWith(
        status: ReminderStateStatus.error,
        errorMessage: failure.message,
      )),
      (reminders) => emit(state.copyWith(
        status: ReminderStateStatus.loaded,
        reminders: reminders,
      )),
    );
  }

  @override
  Future<void> close() {
    _reminderSubscription?.cancel();
    return super.close();
  }
}
