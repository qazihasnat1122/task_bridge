import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/errors/app_exception.dart';
import '../../tasks/domain/comment_model.dart';
import 'package:uuid/uuid.dart';

abstract class CommentRepository {
  Stream<List<CommentModel>> watchComments(String workspaceId, String taskId);
  Future<void> addComment(String workspaceId, CommentModel comment);
  Future<void> deleteComment(String workspaceId, String taskId, String commentId);
}

class FirebaseCommentRepository implements CommentRepository {
  final FirebaseFirestore _firestore;

  FirebaseCommentRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<List<CommentModel>> watchComments(String workspaceId, String taskId) {
    return _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .collection('tasks')
        .doc(taskId)
        .collection('comments')
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        if (data['createdAt'] is Timestamp) {
          data['createdAt'] = (data['createdAt'] as Timestamp).toDate().toIso8601String();
        }
        if (data['editedAt'] is Timestamp) {
          data['editedAt'] = (data['editedAt'] as Timestamp).toDate().toIso8601String();
        }
        return CommentModel.fromJson(data);
      }).toList();
    });
  }

  @override
  Future<void> addComment(String workspaceId, CommentModel comment) async {
    try {
      final json = comment.toJson();
      if (comment.createdAt != null) {
        json['createdAt'] = Timestamp.fromDate(comment.createdAt!);
      }
      if (comment.editedAt != null) {
        json['editedAt'] = Timestamp.fromDate(comment.editedAt!);
      }
      
      await _firestore
          .collection('workspaces')
          .doc(workspaceId)
          .collection('tasks')
          .doc(comment.taskId)
          .collection('comments')
          .doc(comment.id)
          .set(json);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<void> deleteComment(String workspaceId, String taskId, String commentId) async {
    try {
      await _firestore
          .collection('workspaces')
          .doc(workspaceId)
          .collection('tasks')
          .doc(taskId)
          .collection('comments')
          .doc(commentId)
          .delete();
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }
}
