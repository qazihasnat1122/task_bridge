// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) {
  return _UserSettings.fromJson(json);
}

/// @nodoc
mixin _$UserSettings {
  bool get pushEnabled => throw _privateConstructorUsedError;
  bool get emailReminders => throw _privateConstructorUsedError;
  String get theme => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  int get defaultReminderMinutes => throw _privateConstructorUsedError;
  String get defaultTaskView => throw _privateConstructorUsedError;
  bool get showCompletedTasks => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSettingsCopyWith<UserSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSettingsCopyWith<$Res> {
  factory $UserSettingsCopyWith(
          UserSettings value, $Res Function(UserSettings) then) =
      _$UserSettingsCopyWithImpl<$Res, UserSettings>;
  @useResult
  $Res call(
      {bool pushEnabled,
      bool emailReminders,
      String theme,
      String language,
      int defaultReminderMinutes,
      String defaultTaskView,
      bool showCompletedTasks});
}

/// @nodoc
class _$UserSettingsCopyWithImpl<$Res, $Val extends UserSettings>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushEnabled = null,
    Object? emailReminders = null,
    Object? theme = null,
    Object? language = null,
    Object? defaultReminderMinutes = null,
    Object? defaultTaskView = null,
    Object? showCompletedTasks = null,
  }) {
    return _then(_value.copyWith(
      pushEnabled: null == pushEnabled
          ? _value.pushEnabled
          : pushEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      emailReminders: null == emailReminders
          ? _value.emailReminders
          : emailReminders // ignore: cast_nullable_to_non_nullable
              as bool,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      defaultReminderMinutes: null == defaultReminderMinutes
          ? _value.defaultReminderMinutes
          : defaultReminderMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      defaultTaskView: null == defaultTaskView
          ? _value.defaultTaskView
          : defaultTaskView // ignore: cast_nullable_to_non_nullable
              as String,
      showCompletedTasks: null == showCompletedTasks
          ? _value.showCompletedTasks
          : showCompletedTasks // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSettingsImplCopyWith<$Res>
    implements $UserSettingsCopyWith<$Res> {
  factory _$$UserSettingsImplCopyWith(
          _$UserSettingsImpl value, $Res Function(_$UserSettingsImpl) then) =
      __$$UserSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool pushEnabled,
      bool emailReminders,
      String theme,
      String language,
      int defaultReminderMinutes,
      String defaultTaskView,
      bool showCompletedTasks});
}

/// @nodoc
class __$$UserSettingsImplCopyWithImpl<$Res>
    extends _$UserSettingsCopyWithImpl<$Res, _$UserSettingsImpl>
    implements _$$UserSettingsImplCopyWith<$Res> {
  __$$UserSettingsImplCopyWithImpl(
      _$UserSettingsImpl _value, $Res Function(_$UserSettingsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushEnabled = null,
    Object? emailReminders = null,
    Object? theme = null,
    Object? language = null,
    Object? defaultReminderMinutes = null,
    Object? defaultTaskView = null,
    Object? showCompletedTasks = null,
  }) {
    return _then(_$UserSettingsImpl(
      pushEnabled: null == pushEnabled
          ? _value.pushEnabled
          : pushEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      emailReminders: null == emailReminders
          ? _value.emailReminders
          : emailReminders // ignore: cast_nullable_to_non_nullable
              as bool,
      theme: null == theme
          ? _value.theme
          : theme // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      defaultReminderMinutes: null == defaultReminderMinutes
          ? _value.defaultReminderMinutes
          : defaultReminderMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      defaultTaskView: null == defaultTaskView
          ? _value.defaultTaskView
          : defaultTaskView // ignore: cast_nullable_to_non_nullable
              as String,
      showCompletedTasks: null == showCompletedTasks
          ? _value.showCompletedTasks
          : showCompletedTasks // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSettingsImpl implements _UserSettings {
  const _$UserSettingsImpl(
      {this.pushEnabled = true,
      this.emailReminders = true,
      this.theme = 'system',
      this.language = 'en',
      this.defaultReminderMinutes = 30,
      this.defaultTaskView = 'list',
      this.showCompletedTasks = true});

  factory _$UserSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSettingsImplFromJson(json);

  @override
  @JsonKey()
  final bool pushEnabled;
  @override
  @JsonKey()
  final bool emailReminders;
  @override
  @JsonKey()
  final String theme;
  @override
  @JsonKey()
  final String language;
  @override
  @JsonKey()
  final int defaultReminderMinutes;
  @override
  @JsonKey()
  final String defaultTaskView;
  @override
  @JsonKey()
  final bool showCompletedTasks;

  @override
  String toString() {
    return 'UserSettings(pushEnabled: $pushEnabled, emailReminders: $emailReminders, theme: $theme, language: $language, defaultReminderMinutes: $defaultReminderMinutes, defaultTaskView: $defaultTaskView, showCompletedTasks: $showCompletedTasks)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSettingsImpl &&
            (identical(other.pushEnabled, pushEnabled) ||
                other.pushEnabled == pushEnabled) &&
            (identical(other.emailReminders, emailReminders) ||
                other.emailReminders == emailReminders) &&
            (identical(other.theme, theme) || other.theme == theme) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.defaultReminderMinutes, defaultReminderMinutes) ||
                other.defaultReminderMinutes == defaultReminderMinutes) &&
            (identical(other.defaultTaskView, defaultTaskView) ||
                other.defaultTaskView == defaultTaskView) &&
            (identical(other.showCompletedTasks, showCompletedTasks) ||
                other.showCompletedTasks == showCompletedTasks));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pushEnabled,
      emailReminders,
      theme,
      language,
      defaultReminderMinutes,
      defaultTaskView,
      showCompletedTasks);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      __$$UserSettingsImplCopyWithImpl<_$UserSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSettingsImplToJson(
      this,
    );
  }
}

abstract class _UserSettings implements UserSettings {
  const factory _UserSettings(
      {final bool pushEnabled,
      final bool emailReminders,
      final String theme,
      final String language,
      final int defaultReminderMinutes,
      final String defaultTaskView,
      final bool showCompletedTasks}) = _$UserSettingsImpl;

  factory _UserSettings.fromJson(Map<String, dynamic> json) =
      _$UserSettingsImpl.fromJson;

  @override
  bool get pushEnabled;
  @override
  bool get emailReminders;
  @override
  String get theme;
  @override
  String get language;
  @override
  int get defaultReminderMinutes;
  @override
  String get defaultTaskView;
  @override
  bool get showCompletedTasks;
  @override
  @JsonKey(ignore: true)
  _$$UserSettingsImplCopyWith<_$UserSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
