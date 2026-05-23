import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../auth/domain/auth_provider.dart';
import 'user_settings.dart';

part 'settings_provider.g.dart';

@riverpod
class UserSettingsNotifier extends _$UserSettingsNotifier {
  @override
  UserSettings build() {
    final user = ref.watch(currentUserProvider).valueOrNull;
    return user?.settings ?? const UserSettings();
  }

  void updateSettings(UserSettings settings) {
    state = settings;
    // Ideally save to backend/Hive here
  }
}
