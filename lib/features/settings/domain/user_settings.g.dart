// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSettingsImpl _$$UserSettingsImplFromJson(Map<String, dynamic> json) =>
    _$UserSettingsImpl(
      pushEnabled: json['pushEnabled'] as bool? ?? true,
      emailReminders: json['emailReminders'] as bool? ?? true,
      theme: json['theme'] as String? ?? 'system',
      language: json['language'] as String? ?? 'en',
      defaultReminderMinutes: json['defaultReminderMinutes'] as int? ?? 30,
      defaultTaskView: json['defaultTaskView'] as String? ?? 'list',
      showCompletedTasks: json['showCompletedTasks'] as bool? ?? true,
    );

Map<String, dynamic> _$$UserSettingsImplToJson(_$UserSettingsImpl instance) =>
    <String, dynamic>{
      'pushEnabled': instance.pushEnabled,
      'emailReminders': instance.emailReminders,
      'theme': instance.theme,
      'language': instance.language,
      'defaultReminderMinutes': instance.defaultReminderMinutes,
      'defaultTaskView': instance.defaultTaskView,
      'showCompletedTasks': instance.showCompletedTasks,
    };
