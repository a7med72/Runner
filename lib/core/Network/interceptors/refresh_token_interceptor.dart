import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/core/Network/api_constants.dart';
import 'package:runnerapp/core/Network/logout_handler.dart';
import 'package:runnerapp/core/Network/token_manager.dart';
import 'package:runnerapp/Feature/Auth/data/models/refresh_token_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/refresh_token_response.dart';

/// Interceptor that handles token refresh on 401 Unauthorized responses.
///
/// Production features:
/// - Detects 401 responses and attempts token refresh
/// - Prevents infinite refresh loops (max 1 retry)
/// - Prevents duplicate refresh requests (single refresh for multiple 401s)
/// - Queues pending requests during refresh
/// - Retries original request with new token after successful refresh
/// - Triggers logout if refresh fails
/// - Uses separate Dio instance to prevent interceptor recursion
class RefreshTokenInterceptor extends Interceptor {
  final Dio _dio;

  // Prevents duplicate refresh requests
  static Completer<bool>? _refreshCompleter;

  // Track if request has already been retried to prevent infinite loops
  static const String _retryKey = 'refresh_token_retry';

  RefreshTokenInterceptor(this._dio);

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Only handle 401 Unauthorized errors
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Check if this request was already retried (prevent infinite loops)
    if (err.requestOptions.extra[_retryKey] == true) {
      if (kDebugMode) {
        debugPrint('🔴 Request already retried, giving up');
      }
      // Logout user since refresh failed
      await _handleLogout();
      return handler.next(err);
    }

    // Skip refresh for public endpoints and refresh endpoint itself
    final isPublicEndpoint = ApiConstants.publicEndpoints.any(
      (endpoint) => err.requestOptions.path.contains(endpoint),
    );
    final isRefreshEndpoint = err.requestOptions.path.contains(
      ApiConstants.refreshToken,
    );

    if (isPublicEndpoint || isRefreshEndpoint) {
      return handler.next(err);
    }

    if (kDebugMode) {
      debugPrint('🔄 401 detected, attempting token refresh...');
    }

    try {
      // Attempt to refresh token
      final refreshed = await _refreshToken();

      if (refreshed) {
        // Retry original request with new token
        final newToken = await TokenManager.getAccessToken();

        // Mark this request as retried to prevent infinite loops
        err.requestOptions.extra[_retryKey] = true;

        // Update Authorization header
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

        if (kDebugMode) {
          debugPrint('✅ Token refreshed, retrying original request');
        }

        // Retry the original request
        final response = await _dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } else {
        // Refresh failed, logout user
        if (kDebugMode) {
          debugPrint('🔴 Token refresh failed, logging out');
        }
        await _handleLogout();
        return handler.next(err);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('🔴 Error during token refresh: $e');
      }
      await _handleLogout();
      return handler.next(err);
    }
  }

  /// Refresh access token using refresh token.
  ///
  /// Prevents duplicate refresh requests by using a Completer.
  /// If a refresh is already in progress, subsequent calls will wait for it.
  Future<bool> _refreshToken() async {
    // If refresh is already in progress, wait for it
    if (_refreshCompleter != null) {
      if (kDebugMode) {
        debugPrint('⏳ Refresh already in progress, waiting...');
      }
      return await _refreshCompleter!.future;
    }

    // Create new refresh completer
    _refreshCompleter = Completer<bool>();

    try {
      // Get refresh token from storage
      final refreshToken = await TokenManager.getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        if (kDebugMode) {
          debugPrint('🔴 No refresh token available');
        }
        _refreshCompleter!.complete(false);
        return false;
      }

      // Create a separate Dio instance without interceptors to avoid recursion
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.apiBaseUrl,
          headers: {'Content-Type': 'application/json'},
        ),
      );

      // Call refresh endpoint
      final response = await refreshDio.post(
        ApiConstants.refreshToken,
        data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final refreshResponse = RefreshTokenResponse.fromJson(response.data);

        // Save new tokens
        await TokenManager.saveAccessToken(refreshResponse.token);
        if (refreshResponse.refreshToken != null) {
          await TokenManager.saveRefreshToken(refreshResponse.refreshToken!);
        }

        if (kDebugMode) {
          debugPrint('✅ Tokens refreshed successfully');
        }

        _refreshCompleter!.complete(true);
        return true;
      } else {
        if (kDebugMode) {
          debugPrint('🔴 Refresh failed with status: ${response.statusCode}');
        }
        _refreshCompleter!.complete(false);
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('🔴 Refresh token error: $e');
      }
      _refreshCompleter!.complete(false);
      return false;
    } finally {
      // Clear completer after completion
      _refreshCompleter = null;
    }
  }

  /// Handle logout: clear tokens and navigate to login.
  ///
  /// Uses LogoutHandler for centralized logout logic including navigation.
  Future<void> _handleLogout() async {
    await LogoutHandler.logout();

    if (kDebugMode) {
      debugPrint('🔓 User logged out due to token refresh failure');
    }
  }
}
