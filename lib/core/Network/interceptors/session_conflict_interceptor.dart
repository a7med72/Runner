import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:runnerapp/core/Network/logout_handler.dart';

/// Interceptor that handles session conflicts globally.
///
/// Detects HTTP 424 status or "same user" messages and:
/// - Clears all tokens
/// - Navigates to login page
class SessionConflictInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Check for session conflict (HTTP 424 or specific message)
    final isSessionConflict =
        err.response?.statusCode == 424 ||
        _isSessionConflictMessage(err.response?.data);

    if (isSessionConflict) {
      debugPrint('🚨 Session conflict detected - logging out user');

      // Use LogoutHandler to clear tokens and navigate
      WidgetsBinding.instance.addPostFrameCallback((_) {
        LogoutHandler.logout();
      });

      // Pass the error to the next handler
      return handler.next(err);
    }

    // Not a session conflict, pass to next interceptor
    return handler.next(err);
  }

  /// Check if the response data contains a session conflict message
  bool _isSessionConflictMessage(dynamic data) {
    if (data == null) return false;

    try {
      if (data is Map) {
        final message = data['message']?.toString().toLowerCase() ?? '';
        return message.contains('same user') ||
            message.contains('different device') ||
            message.contains('logged in from');
      }

      if (data is String) {
        final message = data.toLowerCase();
        return message.contains('same user') ||
            message.contains('different device') ||
            message.contains('logged in from');
      }
    } catch (e) {
      debugPrint('⚠️ Error parsing session conflict message: $e');
    }

    return false;
  }
}
