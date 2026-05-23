import 'package:freezed_annotation/freezed_annotation.dart';
import '../../settings/domain/user_settings.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required String email,
    required String displayName,
    String? photoUrl,
    required DateTime createdAt,
    required UserSettings settings,
    @Default([]) List<String> workspaceIds,
    @Default('free') String plan, // 'free' | 'pro'
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
