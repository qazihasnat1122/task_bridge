import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../settings/domain/settings_provider.dart';
import '../../auth/domain/auth_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(userSettingsNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Push Notifications'),
            value: settings.pushEnabled,
            onChanged: (val) {
              ref.read(userSettingsNotifierProvider.notifier).updateSettings(
                    settings.copyWith(pushEnabled: val),
                  );
            },
          ),
          SwitchListTile(
            title: const Text('Email Reminders'),
            value: settings.emailReminders,
            onChanged: (val) {
              ref.read(userSettingsNotifierProvider.notifier).updateSettings(
                    settings.copyWith(emailReminders: val),
                  );
            },
          ),
          ListTile(
            title: const Text('Sign Out'),
            leading: const Icon(Icons.logout, color: Colors.red),
            onTap: () {
              ref.read(authRepositoryProvider).signOut();
            },
          ),
        ],
      ),
    );
  }
}
