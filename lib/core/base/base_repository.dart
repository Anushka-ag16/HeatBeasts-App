import 'package:heatbeasts/core/errors/exceptions.dart';
import 'package:heatbeasts/core/errors/failures.dart';
import 'package:heatbeasts/core/utils/app_logger.dart';

/// Base repository that provides common functionality for all repositories.
/// Handles API call error wrapping and logging.
abstract class BaseRepository {
  /// Wrap an API call with error handling
  /// Returns data on success, throws Failure on error
  Future<T> safeApiCall<T>({
    required Future<T> Function() call,
    String? errorMessage,
  }) async {
    try {
      return await call();
    } on ServerException catch (e) {
      AppLogger.error('ServerException: ${e.message}');
      throw ServerFailure(e.message);
    } on NetworkException catch (e) {
      AppLogger.error('NetworkException: ${e.message}');
      throw NetworkFailure(e.message);
    } on CacheException catch (e) {
      AppLogger.error('CacheException: ${e.message}');
      throw CacheFailure(e.message);
    } on UnauthorizedException catch (e) {
      AppLogger.error('UnauthorizedException: ${e.message}');
      throw UnauthorizedFailure(e.message);
    } catch (e) {
      AppLogger.error('UnknownException: $e');
      throw UnknownFailure(errorMessage ?? e.toString());
    }
  }

  /// Wrap a cache operation with error handling
  Future<T> safeCacheCall<T>({
    required Future<T> Function() call,
    String? errorMessage,
  }) async {
    try {
      return await call();
    } catch (e) {
      AppLogger.error('CacheError: $e');
      throw CacheFailure(errorMessage ?? 'Cache operation failed');
    }
  }
}
