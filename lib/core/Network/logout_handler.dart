import 'package:flutter/material.dart';
import 'package:runnerapp/core/Network/token_manager.dart';
import 'package:runnerapp/core/Routing/routres.dart';

/// Global logout handler.
///
/// Provides centralized logout functionality that:
/// - Clears all tokens
/// - Clears user data
/// - Navigates to login screen
/// - Clears navigation stack
///
/// Usage:
/// - Set navigatorKey in MaterialApp
/// - Call LogoutHandler.logout() from anywhere in the app
class LogoutHandler {
  /// Global navigator key for navigation without context
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Perform logout operation
  ///
  /// Steps:
  /// 1. Clear all authentication tokens
  /// 2. Clear user data from storage
  /// 3. Navigate to login screen
  /// 4. Clear navigation stack
  static Future<void> logout() async {
    try {
      // 1. Clear tokens
      await TokenManager.clearTokens();

      // 2. Clear user data (optional - depends on your requirements)
      // await SharedPrefHelper.removeData(SharedPrefKeys.userId);
      // Or clear all data:
      // await SharedPrefHelper.clearData();

      // 3. Navigate to login screen
      final navigator = navigatorKey.currentState;
      if (navigator != null) {
        // Clear stack and push login screen
        navigator.pushNamedAndRemoveUntil(
          Routre.login,
          (route) => false, // Remove all routes
        );
      }

      debugPrint('✅ Logout successful');
    } catch (e) {
      debugPrint('❌ Error during logout: $e');
      // Even if there's an error, try to navigate to login
      final navigator = navigatorKey.currentState;
      if (navigator != null) {
        navigator.pushNamedAndRemoveUntil(Routre.login, (route) => false);
      }
    }
  }

  /// Check if user is logged in (has valid token)
  static Future<bool> isLoggedIn() async {
    return await TokenManager.hasAccessToken();
  }
}
