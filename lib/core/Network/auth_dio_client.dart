import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/core/Network/api_constants.dart';
import 'package:runnerapp/core/Network/interceptors/logging_interceptor.dart';

/// Separate Dio client for authentication endpoints.
///
/// Why separate?
/// - Login/Register endpoints don't need auth tokens
/// - Prevents interceptor recursion issues
/// - No refresh token interceptor (would cause infinite loops)
/// - Only includes logging for debugging
///
/// Use this for:
/// - Login
/// - Register
/// - Any public endpoints that shouldn't have auth
class AuthDioClient {
  late Dio dio;

  AuthDioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {"Content-Type": "application/json"},
      ),
    );

    // Only add logging interceptor - NO auth or refresh interceptors
    if (kDebugMode) {
      dio.interceptors.add(LoggingInterceptor.create());
    }
  }
}
