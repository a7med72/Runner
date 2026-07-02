import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/core/Network/api_constants.dart';
import 'package:runnerapp/core/Network/token_manager.dart';

/// Interceptor that adds Authorization header with Bearer token to requests.
///
/// Features:
/// - Automatically injects access token from secure storage
/// - Skips authentication for public endpoints (login, register)
/// - Only adds header if token exists
class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Check if this is a public endpoint (no auth required)
    final isPublicEndpoint = ApiConstants.publicEndpoints.any(
      (endpoint) => options.path.contains(endpoint),
    );

    if (isPublicEndpoint) {
      if (kDebugMode) {
        debugPrint('🔓 Public endpoint: ${options.path} - Skipping auth');
      }
      return handler.next(options);
    }

    // Get access token from secure storage
    final token = await TokenManager.getAccessToken();

    if (token != null && token.isNotEmpty) {
      // Add Authorization header
      options.headers['Authorization'] = 'Bearer $token';
      if (kDebugMode) {
        debugPrint('🔐 Added auth token to: ${options.path}');
      }
    } else {
      if (kDebugMode) {
        debugPrint('⚠️ No token found for: ${options.path}');
      }
    }

    return handler.next(options);
  }
}
