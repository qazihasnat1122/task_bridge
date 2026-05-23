import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_repository.dart';
import 'user_model.dart';

part 'auth_provider.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return FirebaseAuthRepository();
}

@riverpod
Stream<User?> authStateChanges(AuthStateChangesRef ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges();
}

@riverpod
Future<UserModel> currentUser(CurrentUserRef ref) async {
  final user = await ref.watch(authStateChangesProvider.future);
  if (user == null) throw Exception('Not authenticated');
  final repo = ref.watch(authRepositoryProvider);
  // Need getUser in repository. Mocking here.
  return repo.getUser(user.uid);
}
