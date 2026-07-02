import 'package:flutter/foundation.dart';
import 'package:runnerapp/core/Helpers/Storage/SharedPreference/secure_storage_helper.dart';
import 'package:runnerapp/core/Helpers/constans.dart';

/// Manages access tokens and refresh tokens securely.
///
/// This class provides:
/// - Secure storage of access and refresh tokens
/// - Token retrieval
/// - Token clearing on logout
/// - Optional token expiry tracking
class TokenManager {
  TokenManager._();

  /// Save access token securely
  static Future<void> saveAccessToken(String token) async {
    await SecureStorageHelper.setDataSecure(SharedPrefKeys.userToken, token);
    if (kDebugMode) {
      debugPrint('✅ Access token saved');
    }
  }

  /// Save refresh token securely
  static Future<void> saveRefreshToken(String token) async {
    await SecureStorageHelper.setDataSecure(SharedPrefKeys.refreshToken, token);
    if (kDebugMode) {
      debugPrint('✅ Refresh token saved');
    }
  }

  /// Save both tokens at once (typically after login/refresh)
  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      saveAccessToken(accessToken),
      saveRefreshToken(refreshToken),
    ]);
  }

  /// Get access token
  static Future<String?> getAccessToken() async {
    return await SecureStorageHelper.getDataSecure(SharedPrefKeys.userToken);
  }

  /// Get refresh token
  static Future<String?> getRefreshToken() async {
    return await SecureStorageHelper.getDataSecure(SharedPrefKeys.refreshToken);
  }

  /// Check if user has valid access token
  static Future<bool> hasAccessToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Check if user has valid refresh token
  static Future<bool> hasRefreshToken() async {
    final token = await getRefreshToken();
    return token != null && token.isNotEmpty;
  }

  /// Clear all tokens (logout)
  static Future<void> clearTokens() async {
    await Future.wait([
      SecureStorageHelper.removeDataSecure(SharedPrefKeys.userToken),
      SecureStorageHelper.removeDataSecure(SharedPrefKeys.refreshToken),
    ]);
    if (kDebugMode) {
      debugPrint('🔓 All tokens cleared');
    }
  }

  /// Optional: Save token expiry timestamp
  /// Use this if your backend returns token expiry time
  static Future<void> saveTokenExpiry(DateTime expiry) async {
    await SecureStorageHelper.setDataSecure(
      SharedPrefKeys.tokenExpiry,
      expiry.millisecondsSinceEpoch.toString(),
    );
  }

  /// Optional: Check if token is expired
  static Future<bool> isTokenExpired() async {
    final expiryStr = await SecureStorageHelper.getDataSecure(
      SharedPrefKeys.tokenExpiry,
    );
    if (expiryStr == null) return false;

    final expiry = DateTime.fromMillisecondsSinceEpoch(int.parse(expiryStr));
    return DateTime.now().isAfter(expiry);
  }
}
