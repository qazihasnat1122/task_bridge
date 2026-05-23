// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      photoUrl: json['photoUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      settings: UserSettings.fromJson(json['settings'] as Map<String, dynamic>),
      workspaceIds: (json['workspaceIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      plan: json['plan'] as String? ?? 'free',
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoUrl': instance.photoUrl,
      'createdAt': instance.createdAt.toIso8601String(),
      'settings': instance.settings,
      'workspaceIds': instance.workspaceIds,
      'plan': instance.plan,
    };
