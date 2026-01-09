/// Base exception class for the application
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppException(this.message, {this.code, this.originalError});

  @override
  String toString() => 'AppException: $message';
}

/// Exception for cache/storage errors
class CacheException extends AppException {
  CacheException(super.message, {super.code, super.originalError});
}

/// Exception for validation errors
class ValidationException extends AppException {
  ValidationException(super.message, {super.code, super.originalError});
}
