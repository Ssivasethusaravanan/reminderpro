// lib4/data/datasources/remote/firebase_reminder_datasource.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/exceptions.dart';
import '../../../domain/entities/reminder.dart';
import '../../models/reminder_model.dart';

abstract class FirebaseReminderDataSource {
  Future<List<ReminderModel>> getReminders(String userId);
  Future<ReminderModel> getReminderById(String reminderId);
  Future<String> createReminder(ReminderModel reminder);
  Future<void> updateReminder(ReminderModel reminder);
  Future<void> deleteReminder(String reminderId);
  Future<List<ReminderModel>> getRemindersByStatus(
    String userId,
    ReminderStatus status,
  );
  Future<List<ReminderModel>> getRemindersByCategory(
    String userId,
    ReminderCategory category,
  );
  Future<List<ReminderModel>> getRemindersByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  );
  Future<void> markReminderAsCompleted(String reminderId);
  Stream<List<ReminderModel>> watchReminders(String userId);
}

class FirebaseReminderDataSourceImpl implements FirebaseReminderDataSource {
  final FirebaseFirestore _firestore;

  FirebaseReminderDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  CollectionReference get _remindersCollection =>
      _firestore.collection('reminders');

  @override
  Future<List<ReminderModel>> getReminders(String userId) async {
    try {
      final querySnapshot = await _remindersCollection
          .where('userId', isEqualTo: userId)
          .orderBy('dateTime', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Failed to fetch reminders: $e');
    }
  }

  @override
  Future<ReminderModel> getReminderById(String reminderId) async {
    try {
      final doc = await _remindersCollection.doc(reminderId).get();

      if (!doc.exists) {
        throw ServerException(message: 'Reminder not found');
      }

      return ReminderModel.fromFirestore(doc);
    } catch (e) {
      throw ServerException(message: 'Failed to fetch reminder: $e');
    }
  }

  @override
  Future<String> createReminder(ReminderModel reminder) async {
    try {
      final docRef = await _remindersCollection.add(reminder.toFirestore());
      return docRef.id;
    } catch (e) {
      throw ServerException(message: 'Failed to create reminder: $e');
    }
  }

  @override
  Future<void> updateReminder(ReminderModel reminder) async {
    try {
      final updatedData = reminder.toFirestore();
      updatedData['updatedAt'] = FieldValue.serverTimestamp();

      await _remindersCollection.doc(reminder.id).update(updatedData);
    } catch (e) {
      throw ServerException(message: 'Failed to update reminder: $e');
    }
  }

  @override
  Future<void> deleteReminder(String reminderId) async {
    try {
      await _remindersCollection.doc(reminderId).delete();
    } catch (e) {
      throw ServerException(message: 'Failed to delete reminder: $e');
    }
  }

  @override
  Future<List<ReminderModel>> getRemindersByStatus(
    String userId,
    ReminderStatus status,
  ) async {
    try {
      final querySnapshot = await _remindersCollection
          .where('userId', isEqualTo: userId)
          .where('status', isEqualTo: status.toString().split('.').last)
          .orderBy('dateTime', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(message: 'Failed to fetch reminders by status: $e');
    }
  }

  @override
  Future<List<ReminderModel>> getRemindersByCategory(
    String userId,
    ReminderCategory category,
  ) async {
    try {
      final querySnapshot = await _remindersCollection
          .where('userId', isEqualTo: userId)
          .where('category', isEqualTo: category.toString().split('.').last)
          .orderBy('dateTime', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to fetch reminders by category: $e',
      );
    }
  }

  @override
  Future<List<ReminderModel>> getRemindersByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final querySnapshot = await _remindersCollection
          .where('userId', isEqualTo: userId)
          .where('dateTime',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('dateTime', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .orderBy('dateTime', descending: false)
          .get();

      return querySnapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw ServerException(
        message: 'Failed to fetch reminders by date range: $e',
      );
    }
  }

  @override
  Future<void> markReminderAsCompleted(String reminderId) async {
    try {
      await _remindersCollection.doc(reminderId).update({
        'status': ReminderStatus.completed.toString().split('.').last,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw ServerException(
          message: 'Failed to mark reminder as completed: $e');
    }
  }

  @override
  Stream<List<ReminderModel>> watchReminders(String userId) {
    try {
      return _remindersCollection
          .where('userId', isEqualTo: userId)
          .orderBy('dateTime', descending: false)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => ReminderModel.fromFirestore(doc))
              .toList());
    } catch (e) {
      throw ServerException(message: 'Failed to watch reminders: $e');
    }
  }
}
