// lib4/domain/entities/reminder.dart
import 'package:equatable/equatable.dart';

enum Priority { low, medium, high }

enum ReminderCategory { work, personal, health, shopping, other, finance }

enum ReminderStatus { pending, completed, overdue }

class Reminder extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime dateTime;
  final Priority priority;
  final ReminderCategory category;
  final ReminderStatus status;
  final bool isRecurring;
  final String? recurringPattern;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool notificationEnabled;
  final int notificationAdvanceMinutes;

  const Reminder({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.priority,
    required this.category,
    required this.status,
    this.isRecurring = false,
    this.recurringPattern,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    this.notificationEnabled = true,
    this.notificationAdvanceMinutes = 15,
  });

  Reminder copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    DateTime? dateTime,
    Priority? priority,
    ReminderCategory? category,
    ReminderStatus? status,
    bool? isRecurring,
    String? recurringPattern,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? notificationEnabled,
    int? notificationAdvanceMinutes,
  }) {
    return Reminder(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      status: status ?? this.status,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringPattern: recurringPattern ?? this.recurringPattern,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      notificationAdvanceMinutes:
          notificationAdvanceMinutes ?? this.notificationAdvanceMinutes,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        dateTime,
        priority,
        category,
        status,
        isRecurring,
        recurringPattern,
        tags,
        createdAt,
        updatedAt,
        notificationEnabled,
        notificationAdvanceMinutes,
      ];
}
