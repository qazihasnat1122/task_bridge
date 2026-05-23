import 'package:cloud_firestore/cloud_firestore.dart';

enum NotificationType { task, comment, mention, system }

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final bool isRead;
  final DateTime createdAt;
  final String? taskId;
  final String? projectId;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    required this.createdAt,
    this.taskId,
    this.projectId,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    NotificationType parsedType = NotificationType.system;
    final typeString = json['type'] as String?;
    if (typeString != null) {
      if (typeString == 'task') parsedType = NotificationType.task;
      if (typeString == 'comment') parsedType = NotificationType.comment;
      if (typeString == 'mention') parsedType = NotificationType.mention;
    }

    DateTime parsedDate = DateTime.now();
    if (json['createdAt'] is Timestamp) {
      parsedDate = (json['createdAt'] as Timestamp).toDate();
    } else if (json['createdAt'] is String) {
      parsedDate = DateTime.tryParse(json['createdAt']) ?? DateTime.now();
    }

    return NotificationModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      type: parsedType,
      isRead: json['isRead'] as bool? ?? false,
      createdAt: parsedDate,
      taskId: json['taskId'] as String?,
      projectId: json['projectId'] as String?,
    );
  }
}
