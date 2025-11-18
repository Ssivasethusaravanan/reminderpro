import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure;
import 'package:flow/features/reminder/domain/entities/reminder_repositories.dart'
    show ReminderRepository;

import '../entities/reminder.dart';

class GetRemindersUseCase {
  final ReminderRepository repository;

  GetRemindersUseCase(this.repository);

  Future<Either<Failure, List<Reminder>>> call() async {
    return await repository.getAllReminders();
  }
}
