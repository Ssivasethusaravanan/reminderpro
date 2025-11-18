import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flow/features/reminder/domain/usecases/create_reminder.dart'
    show CreateReminderUseCase;
import 'package:flow/features/reminder/domain/usecases/get_reminder.dart'
    show GetRemindersUseCase;
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flow/core/services/reminder_alarm_service.dart'
    show ReminderAlarmService;
import 'package:flow/features/reminder/presentation/bloc/reminder_event.dart'
    show
        ReminderEvent,
        LoadReminders,
        CreateReminderSubmitted,
        UpdateReminderSubmitted,
        DeleteReminderRequested,
        MarkReminderCompleted,
        WatchRemindersStarted;
import 'package:flow/features/reminder/presentation/bloc/reminders_state.dart'
    show
        ReminderState,
        ReminderInitial,
        ReminderLoading,
        ReminderLoaded,
        ReminderCreating,
        ReminderCreated,
        ReminderUpdating,
        ReminderUpdated,
        ReminderDeleting,
        ReminderDeleted,
        ReminderError;

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  final GetRemindersUseCase getRemindersUseCase;
  final CreateReminderUseCase createReminderUseCase;
  final ReminderAlarmService reminderAlarmService;
  StreamSubscription<dynamic>? _remindersSubscription;

  ReminderBloc({
    required this.getRemindersUseCase,
    required this.createReminderUseCase,
    required this.reminderAlarmService,
  }) : super(const ReminderInitial()) {
    on<LoadReminders>(_onLoadReminders);
    on<CreateReminderSubmitted>(_onCreateReminderSubmitted);
    on<UpdateReminderSubmitted>(_onUpdateReminderSubmitted);
    on<DeleteReminderRequested>(_onDeleteReminderRequested);
    on<MarkReminderCompleted>(_onMarkReminderCompleted);
    on<WatchRemindersStarted>(_onWatchRemindersStarted);
  }

  /// Load reminders once from Firebase
  Future<void> _onLoadReminders(
    LoadReminders event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderLoading());

    final result = await getRemindersUseCase();

    result.fold((failure) => emit(ReminderError(failure.message)), (reminders) {
      // Schedule alarms for loaded reminders
      reminderAlarmService.scheduleReminders(reminders);
      emit(ReminderLoaded(reminders));
    });
  }

  /// Watch reminders in real-time from Firebase
  Future<void> _onWatchRemindersStarted(
    WatchRemindersStarted event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderLoading());

    // Cancel previous subscription if any
    await _remindersSubscription?.cancel();

    // Get repository from use case and watch reminders
    await emit.forEach<dynamic>(
      getRemindersUseCase.repository.watchReminders(),
      onData: (result) {
        return result.fold((failure) => ReminderError(failure.message), (
          reminders,
        ) {
          // Reschedule alarms whenever reminders change
          reminderAlarmService.rescheduleAll(reminders);
          return ReminderLoaded(reminders);
        });
      },
      onError: (error, stackTrace) {
        return ReminderError(error.toString());
      },
    );
  }

  /// Create a new reminder in Firebase
  Future<void> _onCreateReminderSubmitted(
    CreateReminderSubmitted event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderCreating());

    final result = await createReminderUseCase(event.reminder);

    result.fold((failure) => emit(ReminderError(failure.message)), (
      reminderId,
    ) async {
      emit(ReminderCreated(reminderId));
      // Schedule alarm for the new reminder
      await reminderAlarmService.scheduleReminder(event.reminder);
      // Reload reminders after creation
      add(const LoadReminders());
    });
  }

  /// Update an existing reminder in Firebase
  Future<void> _onUpdateReminderSubmitted(
    UpdateReminderSubmitted event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderUpdating());

    try {
      final result = await createReminderUseCase.repository.updateReminder(
        event.reminder,
      );

      result.fold((failure) => emit(ReminderError(failure.message)), (_) async {
        emit(const ReminderUpdated());
        // Update alarm for the reminder
        await reminderAlarmService.updateReminder(event.reminder);
        add(const LoadReminders());
      });
    } catch (e) {
      emit(ReminderError('Failed to update reminder: ${e.toString()}'));
    }
  }

  /// Delete a reminder from Firebase
  Future<void> _onDeleteReminderRequested(
    DeleteReminderRequested event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderDeleting());

    try {
      final result = await createReminderUseCase.repository.deleteReminder(
        event.reminderId,
      );

      result.fold((failure) => emit(ReminderError(failure.message)), (_) async {
        emit(const ReminderDeleted());
        // Cancel alarm for the deleted reminder
        await reminderAlarmService.cancelReminder(event.reminderId);
        add(const LoadReminders());
      });
    } catch (e) {
      emit(ReminderError('Failed to delete reminder: ${e.toString()}'));
    }
  }

  /// Mark a reminder as completed in Firebase
  Future<void> _onMarkReminderCompleted(
    MarkReminderCompleted event,
    Emitter<ReminderState> emit,
  ) async {
    try {
      await createReminderUseCase.repository.markAsCompleted(event.reminderId);
      // Cancel alarm for the completed reminder
      await reminderAlarmService.completeReminder(event.reminderId);
      add(const LoadReminders());
    } catch (e) {
      emit(
        ReminderError('Failed to mark reminder as completed: ${e.toString()}'),
      );
    }
  }

  @override
  Future<void> close() {
    _remindersSubscription?.cancel();
    return super.close();
  }
}
