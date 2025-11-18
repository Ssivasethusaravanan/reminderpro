import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure;

import '../entities/reminder.dart';

abstract class ReminderRepository {
  Future<Either<Failure, List<Reminder>>> getAllReminders();
  Future<Either<Failure, Reminder>> getReminderById(String id);
  Future<Either<Failure, String>> createReminder(Reminder reminder);
  Future<Either<Failure, void>> updateReminder(Reminder reminder);
  Future<Either<Failure, void>> deleteReminder(String id);
  Future<Either<Failure, void>> markAsCompleted(String id);
  Stream<Either<Failure, List<Reminder>>> watchReminders();
}
