import 'package:dartz/dartz.dart';
import 'package:flow/core/errors/failiure.dart' show Failure, ServerFailure;
import 'package:flow/features/reminder/domain/entities/reminder_repositories.dart'
    show ReminderRepository;

import '../../domain/entities/reminder.dart';

import '../datasources/reminder_remote_datasource.dart';
import '../models/reminder_model.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderRemoteDataSource remoteDataSource;
  final String userId; // TODO: Get from Auth Service

  ReminderRepositoryImpl({
    required this.remoteDataSource,
    this.userId = 'demo_user', // Temporary hardcoded user
  });

  @override
  Future<Either<Failure, List<Reminder>>> getAllReminders() async {
    try {
      final reminders = await remoteDataSource.getAllReminders(userId);
      // Convert List<ReminderModel> to List<Reminder>
      return Right(reminders.map((model) => model.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Reminder>> getReminderById(String id) async {
    try {
      final reminder = await remoteDataSource.getReminderById(userId, id);
      // Convert ReminderModel to Reminder
      return Right(reminder.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> createReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final reminderId =
          await remoteDataSource.createReminder(userId, reminderModel);
      return Right(reminderId);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      await remoteDataSource.updateReminder(userId, reminderModel);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReminder(String id) async {
    try {
      await remoteDataSource.deleteReminder(userId, id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAsCompleted(String id) async {
    try {
      await remoteDataSource.markAsCompleted(userId, id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Reminder>>> watchReminders() {
    try {
      return remoteDataSource.watchReminders(userId).map((reminders) {
        // Convert List<ReminderModel> to List<Reminder>
        final entities = reminders.map((model) => model.toEntity()).toList();
        return Right<Failure, List<Reminder>>(entities);
      }).handleError((error) {
        return Left<Failure, List<Reminder>>(ServerFailure(error.toString()));
      });
    } catch (e) {
      return Stream.value(Left(ServerFailure(e.toString())));
    }
  }
}
