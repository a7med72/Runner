import 'package:dio/dio.dart';
import 'package:runnerapp/core/Network/api_constants.dart';
import 'package:runnerapp/core/Network/interceptors/auth_interceptor.dart';
import 'package:runnerapp/core/Network/interceptors/error_interceptor.dart';
import 'package:runnerapp/core/Network/interceptors/logging_interceptor.dart';
import 'package:runnerapp/core/Network/interceptors/refresh_token_interceptor.dart';
import 'package:runnerapp/core/Network/interceptors/retry_interceptor.dart';
import 'package:runnerapp/core/Network/interceptors/session_conflict_interceptor.dart';

/// Main Dio client for API requests.
///
/// Configured with:
/// - Base URL and timeouts
/// - Auth interceptor (adds Bearer token)
/// - Refresh token interceptor (handles 401)
/// - Error interceptor (transforms errors)
/// - Retry interceptor (retries network failures)
/// - Logging interceptor (debug mode only)
class DioClient {
  late Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(
          seconds: 60,
        ), // Increased for large responses
        sendTimeout: const Duration(seconds: 30),
        headers: {"Content-Type": "application/json"},
      ),
    );

    // Order matters! Interceptors are executed in the order they're added.
    // For requests: top to bottom
    // For responses/errors: bottom to top
    dio.interceptors.addAll([
      // 1. Retry interceptor (outermost - catches errors first on response)
      RetryInterceptor(maxRetries: 3),

      // 2. Session conflict interceptor (handles 424 status globally)
      SessionConflictInterceptor(),

      // 3. Auth interceptor (adds token to requests)
      AuthInterceptor(),

      // 4. Refresh token interceptor (handles 401 responses)
      RefreshTokenInterceptor(dio),

      // 5. Error interceptor (transforms errors)
      ErrorInterceptor(),

      // 6. Logging interceptor (logs everything - innermost)
      LoggingInterceptor.create(),
    ]);
  }
}
