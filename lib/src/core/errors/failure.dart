/// Base failure class for error handling
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => message;
}

/// Failure for cache/storage errors
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Failure for validation errors
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Failure for general errors
class GeneralFailure extends Failure {
  const GeneralFailure(super.message, {super.code});
}
