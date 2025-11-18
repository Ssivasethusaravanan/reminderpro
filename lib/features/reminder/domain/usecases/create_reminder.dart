import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure;
import 'package:flow/features/reminder/domain/entities/reminder_repositories.dart'
    show ReminderRepository;

import '../entities/reminder.dart';

class CreateReminderUseCase {
  final ReminderRepository repository;

  CreateReminderUseCase(this.repository);

  Future<Either<Failure, String>> call(Reminder reminder) async {
    return await repository.createReminder(reminder);
  }
}
