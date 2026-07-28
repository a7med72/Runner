import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/core/Network/token_manager.dart';

/// Token validator to check if user is authenticated and token is valid
class TokenValidator {
  final AuthLocalDataSource _localDataSource;

  TokenValidator(this._localDataSource);

  /// Check if user is authenticated with valid token
  Future<bool> isAuthenticated() async {
    try {
      // Check if there's a cached login response
      final cachedLogin = _localDataSource.getCachedLoginResponse();
      if (cachedLogin == null || !cachedLogin.isPassed) {
        debugPrint('🔐 No valid cached login found');
        return false;
      }

      // Check if there's a token in secure storage
      final token = await TokenManager.getAccessToken();
      if (token == null || token.isEmpty) {
        debugPrint('🔐 No token found in storage');
        return false;
      }

      // Check if token is expired (if you store expiry time)
      // This is a simple check - you can enhance it with JWT expiry validation
      final isExpired = await _isTokenExpired();
      if (isExpired) {
        debugPrint('🔐 Token has expired');
        return false;
      }

      debugPrint('✅ User is authenticated with valid token');
      return true;
    } catch (e) {
      debugPrint('❌ Error checking authentication: $e');
      return false;
    }
  }

  /// Check if token is expired
  /// You can implement JWT expiry check here
  Future<bool> _isTokenExpired() async {
    // Simple implementation: check last login time
    // You can enhance this by decoding JWT token and checking exp claim

    final cachedLogin = _localDataSource.getCachedLoginResponse();
    if (cachedLogin == null) return true;

    // For now, we assume token is valid if cached data exists
    // TODO: Implement JWT expiry check if needed
    return false;
  }

  /// Clear authentication data
  Future<void> clearAuth() async {
    await TokenManager.clearTokens();
    await _localDataSource.clearCache();
    debugPrint('🗑️ Authentication data cleared');
  }
}
