/// Failure classes for error handling in the domain layer.
/// These are used to pass errors from repositories to controllers.
library;

/// Base failure class
abstract class Failure {
  final String message;

  const Failure(this.message);

  @override
  String toString() => message;
}

/// Server/API related failures
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

/// Network connectivity failures
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

/// Cache/Storage related failures
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache operation failed']);
}

/// Authentication related failures
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(
      [super.message = 'Session expired. Please login again.']);
}

/// Validation failures
class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;

  const ValidationFailure(
    super.message, {
    this.errors,
  });
}

/// Unknown/Generic failures
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'An unexpected error occurred']);
}
