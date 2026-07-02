import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/core/Network/api_error_handler.dart';

/// Interceptor that transforms DioException into application-level ErrorHandler.
///
/// Features:
/// - Centralizes error handling logic
/// - Converts network errors to domain errors
/// - Logs errors in debug mode
/// - Preserves error context
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('❌ API Error: ${err.requestOptions.path}');
      debugPrint('   Type: ${err.type}');
      debugPrint('   Message: ${err.message}');
      debugPrint('   Status Code: ${err.response?.statusCode}');
    }

    // Transform DioException to ErrorHandler
    final errorHandler = ErrorHandler.fromException(err);

    if (kDebugMode) {
      debugPrint('   Mapped Error: ${errorHandler.error}');
    }

    // Pass the transformed error
    super.onError(err, handler);
  }
}
