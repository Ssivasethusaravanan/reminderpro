import 'package:flow/core/services/alarm_services.dart' show AlarmService;
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;

class ReminderAlarmService {
  static final ReminderAlarmService _instance =
      ReminderAlarmService._internal();
  factory ReminderAlarmService() => _instance;
  ReminderAlarmService._internal();

  final AlarmService _alarmService = AlarmService();

  /// Schedule alarms for a list of reminders
  Future<void> scheduleReminders(List<Reminder> reminders) async {
    for (final reminder in reminders) {
      await scheduleReminder(reminder);
    }
  }

  /// Schedule alarm for a single reminder
  Future<void> scheduleReminder(Reminder reminder) async {
    if (!reminder.isCompleted) {
      await _alarmService.scheduleReminderAlarm(reminder);
    }
  }

  /// Update alarm for a reminder
  Future<void> updateReminder(Reminder reminder) async {
    await _alarmService.cancelReminderAlarm(reminder.id);
    await scheduleReminder(reminder);
  }

  /// Cancel alarm for a reminder
  Future<void> cancelReminder(String reminderId) async {
    await _alarmService.cancelReminderAlarm(reminderId);
  }

  /// Mark reminder as completed and cancel its alarm
  Future<void> completeReminder(String reminderId) async {
    await _alarmService.cancelReminderAlarm(reminderId);
  }

  /// Reschedule all reminders (useful after app restart)
  Future<void> rescheduleAll(List<Reminder> reminders) async {
    await _alarmService.rescheduleAllReminders(reminders);
  }
}
