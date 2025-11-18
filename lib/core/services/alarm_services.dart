import 'package:flow/core/services/notification_services.dart'
    show NotificationService;
import 'package:flow/features/reminder/domain/entities/reminder.dart'
    show Reminder;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show RepeatInterval;

class AlarmService {
  static final AlarmService _instance = AlarmService._internal();
  factory AlarmService() => _instance;
  AlarmService._internal();

  final NotificationService _notificationService = NotificationService();

  /// Schedule alarm for a reminder
  Future<void> scheduleReminderAlarm(Reminder reminder) async {
    final now = DateTime.now();

    // Only schedule if reminder is in the future
    if (reminder.dateTime.isAfter(now) && !reminder.isCompleted) {
      final notificationId = reminder.id.hashCode;

      String body = _buildNotificationBody(reminder);

      if (reminder.repeatEnabled) {
        // Schedule repeating notification
        final interval = _getRepeatInterval(reminder.repeatInterval ?? 'Daily');

        await _notificationService.scheduleRepeatingNotification(
          id: notificationId,
          title: reminder.title,
          body: body,
          firstTime: reminder.dateTime,
          interval: interval,
          payload: reminder.id,
        );
      } else {
        // Schedule one-time notification
        await _notificationService.scheduleNotification(
          id: notificationId,
          title: reminder.title,
          body: body,
          scheduledTime: reminder.dateTime,
          payload: reminder.id,
        );
      }

      // Schedule additional reminder 15 minutes before (for urgent)
      if (reminder.priority == 'Urgent' &&
          reminder.dateTime
              .subtract(const Duration(minutes: 15))
              .isAfter(now)) {
        await _notificationService.scheduleNotification(
          id: notificationId + 1,
          title: '⏰ Reminder in 15 minutes',
          body: reminder.title,
          scheduledTime:
              reminder.dateTime.subtract(const Duration(minutes: 15)),
          payload: reminder.id,
        );
      }
    }
  }

  /// Cancel alarm for a reminder
  Future<void> cancelReminderAlarm(String reminderId) async {
    final notificationId = reminderId.hashCode;
    await _notificationService.cancelNotification(notificationId);
    await _notificationService.cancelNotification(notificationId + 1);
  }

  /// Reschedule all active reminders
  Future<void> rescheduleAllReminders(List<Reminder> reminders) async {
    // Cancel all existing
    await _notificationService.cancelAllNotifications();

    // Reschedule active ones
    for (final reminder in reminders) {
      if (!reminder.isCompleted) {
        await scheduleReminderAlarm(reminder);
      }
    }
  }

  /// Build notification body based on reminder type
  String _buildNotificationBody(Reminder reminder) {
    final buffer = StringBuffer();

    if (reminder.description.isNotEmpty) {
      buffer.write(reminder.description);
      buffer.write(' • ');
    }

    switch (reminder.type) {
      case 'Payment':
        if (reminder.amount != null) {
          buffer.write('Amount: ₹${reminder.amount}');
        }
        break;
      case 'Recharge':
        if (reminder.amount != null) {
          buffer.write('Recharge: ₹${reminder.amount}');
        }
        break;
      case 'Meeting':
        if (reminder.personName != null) {
          buffer.write('With: ${reminder.personName}');
        }
        break;
      case 'Money Owed':
        if (reminder.personName != null && reminder.amount != null) {
          buffer.write('Pay ${reminder.personName}: ₹${reminder.amount}');
        }
        break;
      case 'Money Lent':
        if (reminder.personName != null && reminder.amount != null) {
          buffer.write(
              'Collect from ${reminder.personName}: ₹${reminder.amount}');
        }
        break;
    }

    final result = buffer.toString();
    return result.isNotEmpty ? result : 'Tap to view details';
  }

  /// Convert repeat interval string to RepeatInterval
  RepeatInterval _getRepeatInterval(String interval) {
    switch (interval.toLowerCase()) {
      case 'daily':
        return RepeatInterval.daily;
      case 'weekly':
        return RepeatInterval.weekly;
      default:
        return RepeatInterval.daily;
    }
  }

  /// Show immediate reminder notification
  Future<void> showReminderNow(Reminder reminder) async {
    final notificationId = reminder.id.hashCode;
    final body = _buildNotificationBody(reminder);

    await _notificationService.showNotification(
      id: notificationId,
      title: reminder.title,
      body: body,
      payload: reminder.id,
    );
  }

  /// Get all pending alarms
  Future<int> getPendingAlarmsCount() async {
    final pending = await _notificationService.getPendingNotifications();
    return pending.length;
  }
}
