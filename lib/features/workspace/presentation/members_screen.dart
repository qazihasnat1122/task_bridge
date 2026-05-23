import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/workspace_provider.dart';

class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceAsync = ref.watch(currentWorkspaceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workspace Members'),
      ),
      body: workspaceAsync.when(
        data: (workspace) {
          final membersList = workspace.members.entries.toList();

          return ListView.separated(
            itemCount: membersList.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final entry = membersList[index];
              final uid = entry.key;
              final role = entry.value;

              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(uid), // In a real app, query the user profile for display name
                subtitle: Text('Role: ${role.name}'),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                  onPressed: () {
                    // Remove member logic
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
