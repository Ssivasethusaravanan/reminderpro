// lib4/data/models/reminder_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/reminder.dart';

class ReminderModel extends Reminder {
  const ReminderModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.description,
    required super.dateTime,
    required super.priority,
    required super.category,
    required super.status,
    super.isRecurring,
    super.recurringPattern,
    super.tags,
    required super.createdAt,
    required super.updatedAt,
    super.notificationEnabled,
    super.notificationAdvanceMinutes,
  });

  factory ReminderModel.fromEntity(Reminder reminder) {
    return ReminderModel(
      id: reminder.id,
      userId: reminder.userId,
      title: reminder.title,
      description: reminder.description,
      dateTime: reminder.dateTime,
      priority: reminder.priority,
      category: reminder.category,
      status: reminder.status,
      isRecurring: reminder.isRecurring,
      recurringPattern: reminder.recurringPattern,
      tags: reminder.tags,
      createdAt: reminder.createdAt,
      updatedAt: reminder.updatedAt,
      notificationEnabled: reminder.notificationEnabled,
      notificationAdvanceMinutes: reminder.notificationAdvanceMinutes,
    );
  }

  factory ReminderModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return ReminderModel(
      id: doc.id,
      userId: data['userId'] as String,
      title: data['title'] as String,
      description: data['description'] as String,
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      priority: Priority.values.firstWhere(
        (e) => e.toString() == 'Priority.${data['priority']}',
      ),
      category: ReminderCategory.values.firstWhere(
        (e) => e.toString() == 'ReminderCategory.${data['category']}',
      ),
      status: ReminderStatus.values.firstWhere(
        (e) => e.toString() == 'ReminderStatus.${data['status']}',
      ),
      isRecurring: data['isRecurring'] as bool? ?? false,
      recurringPattern: data['recurringPattern'] as String?,
      tags: List<String>.from(data['tags'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      notificationEnabled: data['notificationEnabled'] as bool? ?? true,
      notificationAdvanceMinutes:
          data['notificationAdvanceMinutes'] as int? ?? 15,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'dateTime': Timestamp.fromDate(dateTime),
      'priority': priority.toString().split('.').last,
      'category': category.toString().split('.').last,
      'status': status.toString().split('.').last,
      'isRecurring': isRecurring,
      'recurringPattern': recurringPattern,
      'tags': tags,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'notificationEnabled': notificationEnabled,
      'notificationAdvanceMinutes': notificationAdvanceMinutes,
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'priority': priority.toString().split('.').last,
      'category': category.toString().split('.').last,
      'status': status.toString().split('.').last,
      'isRecurring': isRecurring,
      'recurringPattern': recurringPattern,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'notificationEnabled': notificationEnabled,
      'notificationAdvanceMinutes': notificationAdvanceMinutes,
    };
  }

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      priority: Priority.values.firstWhere(
        (e) => e.toString() == 'Priority.${json['priority']}',
      ),
      category: ReminderCategory.values.firstWhere(
        (e) => e.toString() == 'ReminderCategory.${json['category']}',
      ),
      status: ReminderStatus.values.firstWhere(
        (e) => e.toString() == 'ReminderStatus.${json['status']}',
      ),
      isRecurring: json['isRecurring'] as bool? ?? false,
      recurringPattern: json['recurringPattern'] as String?,
      tags: List<String>.from(json['tags'] ?? []),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      notificationEnabled: json['notificationEnabled'] as bool? ?? true,
      notificationAdvanceMinutes:
          json['notificationAdvanceMinutes'] as int? ?? 15,
    );
  }
}
