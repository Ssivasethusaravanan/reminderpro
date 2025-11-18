import 'package:equatable/equatable.dart';

class Reminder extends Equatable {
  final String id;
  final String title;
  final String description;
  final String type;
  final DateTime dateTime;
  final String priority;
  final bool isCompleted;
  final bool repeatEnabled;
  final String? repeatInterval;
  final double? amount;
  final String? personName;
  final String? phoneNumber;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Reminder({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.dateTime,
    required this.priority,
    this.isCompleted = false,
    this.repeatEnabled = false,
    this.repeatInterval,
    this.amount,
    this.personName,
    this.phoneNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  Reminder copyWith({
    String? id,
    String? title,
    String? description,
    String? type,
    DateTime? dateTime,
    String? priority,
    bool? isCompleted,
    bool? repeatEnabled,
    String? repeatInterval,
    double? amount,
    String? personName,
    String? phoneNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      repeatEnabled: repeatEnabled ?? this.repeatEnabled,
      repeatInterval: repeatInterval ?? this.repeatInterval,
      amount: amount ?? this.amount,
      personName: personName ?? this.personName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        type,
        dateTime,
        priority,
        isCompleted,
        repeatEnabled,
        repeatInterval,
        amount,
        personName,
        phoneNumber,
        createdAt,
        updatedAt,
      ];
}
