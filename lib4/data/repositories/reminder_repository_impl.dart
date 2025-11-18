// lib4/data/repositories/reminder_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/reminder.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../datasources/remote/firebase_reminder_datasource.dart';
import '../models/reminder_model.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final FirebaseReminderDataSource _remoteDataSource;

  ReminderRepositoryImpl({
    required FirebaseReminderDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, List<Reminder>>> getReminders(String userId) async {
    try {
      final reminders = await _remoteDataSource.getReminders(userId);
      return Right(reminders);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Reminder>> getReminderById(String reminderId) async {
    try {
      final reminder = await _remoteDataSource.getReminderById(reminderId);
      return Right(reminder);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> createReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final id = await _remoteDataSource.createReminder(reminderModel);
      return Right(id);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      await _remoteDataSource.updateReminder(reminderModel);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReminder(String reminderId) async {
    try {
      await _remoteDataSource.deleteReminder(reminderId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Reminder>>> getRemindersByStatus(
    String userId,
    ReminderStatus status,
  ) async {
    try {
      final reminders = await _remoteDataSource.getRemindersByStatus(
        userId,
        status,
      );
      return Right(reminders);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Reminder>>> getRemindersByCategory(
    String userId,
    ReminderCategory category,
  ) async {
    try {
      final reminders = await _remoteDataSource.getRemindersByCategory(
        userId,
        category,
      );
      return Right(reminders);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<Reminder>>> getRemindersByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final reminders = await _remoteDataSource.getRemindersByDateRange(
        userId,
        startDate,
        endDate,
      );
      return Right(reminders);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> markReminderAsCompleted(
    String reminderId,
  ) async {
    try {
      await _remoteDataSource.markReminderAsCompleted(reminderId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Stream<List<Reminder>> watchReminders(String userId) {
    return _remoteDataSource.watchReminders(userId);
  }
}
