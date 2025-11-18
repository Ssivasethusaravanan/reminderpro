import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import '../models/reminder_model.dart';

abstract class ReminderRemoteDataSource {
  Future<List<ReminderModel>> getAllReminders(String userId);
  Future<ReminderModel> getReminderById(String userId, String reminderId);
  Future<String> createReminder(String userId, ReminderModel reminder);
  Future<void> updateReminder(String userId, ReminderModel reminder);
  Future<void> deleteReminder(String userId, String reminderId);
  Future<void> markAsCompleted(String userId, String reminderId);
  Stream<List<ReminderModel>> watchReminders(String userId);
}

class ReminderRemoteDataSourceImpl implements ReminderRemoteDataSource {
  final FirebaseDatabase database;

  ReminderRemoteDataSourceImpl({required this.database});

  DatabaseReference _remindersRef(String userId) {
    return database.ref('users/$userId/reminders');
  }

  @override
  Future<List<ReminderModel>> getAllReminders(String userId) async {
    try {
      final snapshot = await _remindersRef(userId).get();

      if (!snapshot.exists) {
        return [];
      }

      final data = snapshot.value as Map<dynamic, dynamic>;
      return data.entries
          .map((entry) => ReminderModel.fromJson({
                'id': entry.key,
                ...Map<String, dynamic>.from(entry.value as Map),
              }))
          .toList();
    } catch (e) {
      throw Exception('Failed to get reminders: $e');
    }
  }

  @override
  Future<ReminderModel> getReminderById(
    String userId,
    String reminderId,
  ) async {
    try {
      final snapshot = await _remindersRef(userId).child(reminderId).get();

      if (!snapshot.exists) {
        throw Exception('Reminder not found');
      }

      final data = Map<String, dynamic>.from(snapshot.value as Map);
      return ReminderModel.fromJson({'id': reminderId, ...data});
    } catch (e) {
      throw Exception('Failed to get reminder: $e');
    }
  }

  @override
  Future<String> createReminder(
    String userId,
    ReminderModel reminder,
  ) async {
    try {
      final newRef = _remindersRef(userId).push();
      final reminderData = reminder.toJson();
      reminderData.remove('id'); // Remove id as it's the key

      await newRef.set(reminderData);
      return newRef.key!;
    } catch (e) {
      throw Exception('Failed to create reminder: $e');
    }
  }

  @override
  Future<void> updateReminder(
    String userId,
    ReminderModel reminder,
  ) async {
    try {
      final reminderData = jsonDecode(jsonEncode(reminder));
      reminderData.remove('id');

      await _remindersRef(userId)
          .child(jsonDecode(jsonEncode(reminder))['id'])
          .update(reminderData);
    } catch (e) {
      throw Exception('Failed to update reminder: $e');
    }
  }

  @override
  Future<void> deleteReminder(String userId, String reminderId) async {
    try {
      await _remindersRef(userId).child(reminderId).remove();
    } catch (e) {
      throw Exception('Failed to delete reminder: $e');
    }
  }

  @override
  Future<void> markAsCompleted(String userId, String reminderId) async {
    try {
      await _remindersRef(userId).child(reminderId).update({
        'isCompleted': true,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to mark reminder as completed: $e');
    }
  }

  @override
  Stream<List<ReminderModel>> watchReminders(String userId) {
    return _remindersRef(userId).onValue.map((event) {
      if (!event.snapshot.exists) {
        return <ReminderModel>[];
      }

      final data = event.snapshot.value as Map<dynamic, dynamic>;
      return data.entries
          .map((entry) => ReminderModel.fromJson({
                'id': entry.key,
                ...Map<String, dynamic>.from(entry.value as Map),
              }))
          .toList();
    });
  }
}
