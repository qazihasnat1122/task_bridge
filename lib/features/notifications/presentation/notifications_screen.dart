import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../domain/notification_model.dart';
import '../domain/notification_provider.dart';

enum NotificationFilter { all, tasks, comments }

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  NotificationFilter _selectedFilter = NotificationFilter.all;

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.task:
        return Icons.task_alt;
      case NotificationType.comment:
        return Icons.comment;
      case NotificationType.mention:
        return Icons.alternate_email;
      case NotificationType.system:
        return Icons.info_outline;
    }
  }

  Color _getColorForType(NotificationType type) {
    switch (type) {
      case NotificationType.task:
        return AppColors.primary;
      case NotificationType.comment:
        return AppColors.accent;
      case NotificationType.mention:
        return AppColors.priorityUrgent;
      case NotificationType.system:
        return AppColors.textSecondaryLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: Column(
        children: [
          _buildFilters(),
          const Divider(height: 1),
          Expanded(
            child: notificationsAsync.when(
              data: (notifications) {
                final filtered = notifications.where((n) {
                  if (_selectedFilter == NotificationFilter.tasks) {
                    return n.type == NotificationType.task;
                  }
                  if (_selectedFilter == NotificationFilter.comments) {
                    return n.type == NotificationType.comment || n.type == NotificationType.mention;
                  }
                  return true;
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text(
                      'No notifications found',
                      style: AppTextStyles.bodyLarge,
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final notification = filtered[index];
                    return _buildNotificationTile(notification);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
      child: Row(
        children: [
          FilterChip(
            label: const Text('All'),
            selected: _selectedFilter == NotificationFilter.all,
            onSelected: (_) => setState(() => _selectedFilter = NotificationFilter.all),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilterChip(
            label: const Text('Tasks'),
            selected: _selectedFilter == NotificationFilter.tasks,
            onSelected: (_) => setState(() => _selectedFilter = NotificationFilter.tasks),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilterChip(
            label: const Text('Comments'),
            selected: _selectedFilter == NotificationFilter.comments,
            onSelected: (_) => setState(() => _selectedFilter = NotificationFilter.comments),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(NotificationModel notification) {
    return InkWell(
      onTap: () {
        if (notification.taskId != null && notification.taskId!.isNotEmpty) {
          context.push('/tasks/${notification.taskId}');
        }
      },
      child: Container(
        color: notification.isRead ? Colors.transparent : AppColors.primary.withOpacity(0.05),
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: _getColorForType(notification.type).withOpacity(0.2),
              child: Icon(
                _getIconForType(notification.type),
                color: _getColorForType(notification.type),
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: notification.isRead ? FontWeight.normal : FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.body,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    DateFormat('MMM dd, yyyy - hh:mm a').format(notification.createdAt),
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 8),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
