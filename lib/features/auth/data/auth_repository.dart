import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/errors/app_exception.dart';
import '../../settings/domain/user_settings.dart';
import '../domain/user_model.dart';
import '../../workspace/domain/workspace_model.dart';
import 'package:uuid/uuid.dart';

abstract class AuthRepository {
  Future<UserModel> signInWithEmail(String email, String password);
  Future<UserModel> register(String email, String password, String name);
  Future<UserModel> signInWithGoogle();
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> updateDisplayName(String name);
  Future<void> updatePhotoUrl(String url);
  Stream<User?> authStateChanges();
  Future<UserModel> getUser(String uid);
}

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  FirebaseAuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  @override
  Future<UserModel> getUser(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) throw Exception('User not found');
      
      final data = doc.data()!;
      // Handle timestamp conversion
      data['createdAt'] = (data['createdAt'] as Timestamp).toDate().toIso8601String();
      return UserModel.fromJson(data);
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithEmail(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      final user = cred.user!;
      
      try {
        return await getUser(user.uid);
      } catch (e) {
        if (e.toString().contains('User not found')) {
          // If the user exists in Firebase Auth but not in Firestore 
          // (e.g., created manually in console or registration failed halfway)
          // we create the missing documents here.
          final wsId = const Uuid().v4();
          final now = DateTime.now();

          final userModel = UserModel(
            uid: user.uid,
            email: email,
            displayName: user.displayName ?? email.split('@').first,
            createdAt: now,
            settings: const UserSettings(),
            workspaceIds: [wsId],
          );

          final userJson = userModel.toJson();
          userJson['createdAt'] = Timestamp.fromDate(now);
          userJson['settings'] = userModel.settings.toJson();

          await _firestore.collection('users').doc(user.uid).set(userJson);

          final workspace = WorkspaceModel(
            id: wsId,
            name: '${userModel.displayName}\'s Workspace',
            ownerId: user.uid,
            members: {user.uid: WorkspaceRole.owner},
            createdAt: now,
          );

          final wsJson = workspace.toJson();
          wsJson['createdAt'] = Timestamp.fromDate(now);

          await _firestore.collection('workspaces').doc(wsId).set(wsJson);
          
          return userModel;
        }
        rethrow;
      }
    } on FirebaseAuthException catch (e) {
      throw AppException.fromFirebaseAuth(e);
    }
  }

  @override
  Future<UserModel> register(String email, String password, String name) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      final user = cred.user!;
      
      await user.updateDisplayName(name);

      final wsId = const Uuid().v4();
      final now = DateTime.now();

      final userModel = UserModel(
        uid: user.uid,
        email: email,
        displayName: name,
        createdAt: now,
        settings: const UserSettings(),
        workspaceIds: [wsId],
      );

      final userJson = userModel.toJson();
      userJson['createdAt'] = Timestamp.fromDate(now);
      userJson['settings'] = userModel.settings.toJson();

      await _firestore.collection('users').doc(user.uid).set(userJson);

      // Create default workspace
      final workspace = WorkspaceModel(
        id: wsId,
        name: '$name\'s Workspace',
        ownerId: user.uid,
        members: {user.uid: WorkspaceRole.owner},
        createdAt: now,
      );

      final wsJson = workspace.toJson();
      wsJson['createdAt'] = Timestamp.fromDate(now);

      await _firestore.collection('workspaces').doc(wsId).set(wsJson);

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw AppException.fromFirebaseAuth(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    // Basic placeholder for Google SignIn
    throw UnimplementedError('Google sign in not fully configured yet');
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AppException.fromFirebaseAuth(e);
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<void> updateDisplayName(String name) async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.updateDisplayName(name);
      await _firestore.collection('users').doc(user.uid).update({'displayName': name});
    }
  }

  @override
  Future<void> updatePhotoUrl(String url) async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.updatePhotoURL(url);
      await _firestore.collection('users').doc(user.uid).update({'photoUrl': url});
    }
  }
}
