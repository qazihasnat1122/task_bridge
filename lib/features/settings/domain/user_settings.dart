import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_settings.freezed.dart';
part 'user_settings.g.dart';

@freezed
class UserSettings with _$UserSettings {
  const factory UserSettings({
    @Default(true) bool pushEnabled,
    @Default(true) bool emailReminders,
    @Default('system') String theme,
    @Default('en') String language,
    @Default(30) int defaultReminderMinutes,
    @Default('list') String defaultTaskView,
    @Default(true) bool showCompletedTasks,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}
