// lib4/domain/repositories/reminder_repository.dart
import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/reminder.dart';

abstract class ReminderRepository {
  Future<Either<Failure, List<Reminder>>> getReminders(String userId);
  Future<Either<Failure, Reminder>> getReminderById(String reminderId);
  Future<Either<Failure, String>> createReminder(Reminder reminder);
  Future<Either<Failure, void>> updateReminder(Reminder reminder);
  Future<Either<Failure, void>> deleteReminder(String reminderId);
  Future<Either<Failure, List<Reminder>>> getRemindersByStatus(
    String userId,
    ReminderStatus status,
  );
  Future<Either<Failure, List<Reminder>>> getRemindersByCategory(
    String userId,
    ReminderCategory category,
  );
  Future<Either<Failure, List<Reminder>>> getRemindersByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<Either<Failure, void>> markReminderAsCompleted(String reminderId);
  Stream<List<Reminder>> watchReminders(String userId);
}
