// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReminderModelImpl _$$ReminderModelImplFromJson(Map<String, dynamic> json) =>
    _$ReminderModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      type: json['type'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      priority: json['priority'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      repeatEnabled: json['repeatEnabled'] as bool? ?? false,
      repeatInterval: json['repeatInterval'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      personName: json['personName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ReminderModelImplToJson(_$ReminderModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': instance.type,
      'dateTime': instance.dateTime.toIso8601String(),
      'priority': instance.priority,
      'isCompleted': instance.isCompleted,
      'repeatEnabled': instance.repeatEnabled,
      'repeatInterval': instance.repeatInterval,
      'amount': instance.amount,
      'personName': instance.personName,
      'phoneNumber': instance.phoneNumber,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
