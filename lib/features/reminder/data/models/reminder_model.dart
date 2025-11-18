import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/reminder.dart';

part 'reminder_model.freezed.dart';
part 'reminder_model.g.dart';

@freezed
class ReminderModel with _$ReminderModel {
  const ReminderModel._(); // Private constructor for custom methods

  const factory ReminderModel({
    required String id,
    required String title,
    @Default('') String description,
    required String type,
    required DateTime dateTime,
    required String priority,
    @Default(false) bool isCompleted,
    @Default(false) bool repeatEnabled,
    String? repeatInterval,
    double? amount,
    String? personName,
    String? phoneNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ReminderModel;

  factory ReminderModel.fromJson(Map<String, dynamic> json) =>
      _$ReminderModelFromJson(json);

  // Convert to Entity
  Reminder toEntity() {
    return Reminder(
      id: id,
      title: title,
      description: description,
      type: type,
      dateTime: dateTime,
      priority: priority,
      isCompleted: isCompleted,
      repeatEnabled: repeatEnabled,
      repeatInterval: repeatInterval,
      amount: amount,
      personName: personName,
      phoneNumber: phoneNumber,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // Convert from Entity
  static ReminderModel fromEntity(Reminder reminder) {
    return ReminderModel(
      id: reminder.id,
      title: reminder.title,
      description: reminder.description,
      type: reminder.type,
      dateTime: reminder.dateTime,
      priority: reminder.priority,
      isCompleted: reminder.isCompleted,
      repeatEnabled: reminder.repeatEnabled,
      repeatInterval: reminder.repeatInterval,
      amount: reminder.amount,
      personName: reminder.personName,
      phoneNumber: reminder.phoneNumber,
      createdAt: reminder.createdAt,
      updatedAt: reminder.updatedAt,
    );
  }
}
