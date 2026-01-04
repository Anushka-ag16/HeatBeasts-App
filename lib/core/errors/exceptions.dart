/// Custom exception classes for different error types.
library;

/// Base exception class
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Server/API related exceptions
class ServerException extends AppException {
  const ServerException(super.message, {super.statusCode});
}

/// Network connectivity exceptions
class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

/// Cache/Storage related exceptions
class CacheException extends AppException {
  const CacheException([super.message = 'Cache operation failed']);
}

/// Authentication related exceptions
class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized access'])
      : super(statusCode: 401);
}

/// Forbidden access exceptions
class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Access forbidden'])
      : super(statusCode: 403);
}

/// Resource not found exceptions
class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Resource not found'])
      : super(statusCode: 404);
}

/// Validation exceptions
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;

  const ValidationException(
    super.message, {
    this.errors,
  });
}

/// Timeout exceptions
class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timeout']);
}
