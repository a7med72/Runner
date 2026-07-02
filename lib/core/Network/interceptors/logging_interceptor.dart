import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Creates a logging interceptor that only logs in debug mode.
///
/// Uses pretty_dio_logger for formatted, readable logs.
/// Automatically disabled in release mode for security.
///
/// Features:
/// - Pretty formatted request/response logs
/// - Request/response headers
/// - Request/response body
/// - Error logging
/// - Only active in debug mode
class LoggingInterceptor {
  static PrettyDioLogger create() {
    return PrettyDioLogger(
      requestHeader: kDebugMode,
      requestBody: kDebugMode,
      responseBody: kDebugMode,
      responseHeader: false,
      error: kDebugMode,
      compact: true,
      maxWidth: 90,
      // Filter sensitive data from logs
      filter: (options, args) {
        // Don't log if in release mode
        if (!kDebugMode) return false;

        // Don't log sensitive endpoints in detail (optional)
        // You can customize this based on your security requirements
        return true;
      },
    );
  }
}
