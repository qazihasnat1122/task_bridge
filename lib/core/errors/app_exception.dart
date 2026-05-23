class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  factory AppException.unknown([String? message]) {
    return AppException(message ?? 'An unknown error occurred.');
  }

  factory AppException.fromFirebaseAuth(dynamic e) {
    // Basic mapping, assuming FirebaseException is caught and passed here
    return AppException(e.message ?? 'Authentication error', code: e.code);
  }

  factory AppException.fromFirestore(dynamic e) {
    return AppException(e.message ?? 'Database error', code: e.code);
  }

  @override
  String toString() => 'AppException: $message';
}
