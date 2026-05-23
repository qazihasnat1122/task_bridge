// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkspaceModelImpl _$$WorkspaceModelImplFromJson(Map<String, dynamic> json) =>
    _$WorkspaceModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      logoUrl: json['logoUrl'] as String?,
      ownerId: json['ownerId'] as String,
      members: (json['members'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, $enumDecode(_$WorkspaceRoleEnumMap, e)),
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      plan: json['plan'] as String? ?? 'free',
    );

Map<String, dynamic> _$$WorkspaceModelImplToJson(
        _$WorkspaceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'logoUrl': instance.logoUrl,
      'ownerId': instance.ownerId,
      'members': instance.members
          .map((k, e) => MapEntry(k, _$WorkspaceRoleEnumMap[e]!)),
      'createdAt': instance.createdAt.toIso8601String(),
      'plan': instance.plan,
    };

const _$WorkspaceRoleEnumMap = {
  WorkspaceRole.owner: 'owner',
  WorkspaceRole.admin: 'admin',
  WorkspaceRole.member: 'member',
  WorkspaceRole.viewer: 'viewer',
};
