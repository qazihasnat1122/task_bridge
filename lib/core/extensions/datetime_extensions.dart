import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toRelative() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 7) {
      return DateFormat('MMM d, yyyy').format(this);
    } else if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  String formatRelativeDue() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(year, month, day);

    final difference = dueDay.difference(today);

    if (difference.inDays == 0) {
      return 'Today ${DateFormat('HH:mm').format(this)}';
    } else if (difference.inDays == 1) {
      return 'Tomorrow ${DateFormat('HH:mm').format(this)}';
    } else if (difference.inDays == -1) {
      return 'Yesterday ${DateFormat('HH:mm').format(this)}';
    } else if (difference.inDays > 1 && difference.inDays < 7) {
      return DateFormat('EEEE').format(this); // e.g. "Monday"
    } else {
      return DateFormat('MMM d, yyyy').format(this);
    }
  }
}
