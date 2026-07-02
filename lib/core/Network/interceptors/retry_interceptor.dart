import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Interceptor that retries failed requests with exponential backoff.
///
/// Features:
/// - Retries only network failures (connection timeout, receive timeout, connection error)
/// - Does NOT retry client errors (4xx) or server errors (5xx)
/// - Exponential backoff strategy (1s, 2s, 4s, etc.)
/// - Configurable max retry attempts
/// - Prevents retry loops for non-retryable errors
class RetryInterceptor extends Interceptor {
  final int maxRetries;
  final Duration initialDelay;

  RetryInterceptor({
    this.maxRetries = 3,
    this.initialDelay = const Duration(seconds: 1),
  });

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Only retry specific error types
    if (!_shouldRetry(err)) {
      return handler.next(err);
    }

    // Get current retry count
    final retryCount = err.requestOptions.extra['retry_count'] ?? 0;

    if (retryCount >= maxRetries) {
      if (kDebugMode) {
        debugPrint(
          '🔴 Max retries ($maxRetries) reached for ${err.requestOptions.path}',
        );
      }
      return handler.next(err);
    }

    // Calculate delay with exponential backoff
    final delay = initialDelay * (1 << retryCount); // 2^retryCount

    if (kDebugMode) {
      debugPrint(
        '🔄 Retrying request (attempt ${retryCount + 1}/$maxRetries) '
        'after ${delay.inSeconds}s: ${err.requestOptions.path}',
      );
    }

    // Wait before retrying
    await Future.delayed(delay);

    // Increment retry count
    err.requestOptions.extra['retry_count'] = retryCount + 1;

    try {
      // Retry the request
      final response = await Dio().fetch(err.requestOptions);
      return handler.resolve(response);
    } catch (e) {
      if (e is DioException) {
        return handler.next(e);
      }
      return handler.next(err);
    }
  }

  /// Determine if the error should be retried.
  ///
  /// Retry only network-related errors:
  /// - Connection timeout
  /// - Receive timeout
  /// - Send timeout
  /// - Connection errors (no internet)
  ///
  /// Do NOT retry:
  /// - Client errors (400-499)
  /// - Server errors (500-599)
  /// - Cancelled requests
  /// - Bad certificate
  /// - Unknown errors
  bool _shouldRetry(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.connectionError:
        return true;

      case DioExceptionType.badResponse:
        // Don't retry bad responses (4xx, 5xx)
        return false;

      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        return false;
    }
  }
}
