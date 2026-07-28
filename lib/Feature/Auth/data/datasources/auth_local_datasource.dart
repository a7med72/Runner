import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';

/// Local data source for Auth using Hive
class AuthLocalDataSource {
  static const String _authBoxName = 'auth_box';
  static const String _loginCacheKey = 'login_cache';
  static const String _verifyAccountCacheKey = 'verify_account_cache';

  late Box _authBox;

  /// Initialize Hive box
  Future<void> init() async {
    _authBox = await Hive.openBox(_authBoxName);
  }

  /// Cache login response
  Future<void> cacheLoginResponse(LoginResponse response) async {
    await _authBox.put(_loginCacheKey, response.toJson());
  }

  /// Get cached login response
  LoginResponse? getCachedLoginResponse() {
    final json = _authBox.get(_loginCacheKey);
    if (json != null && json is Map) {
      try {
        return LoginResponse.fromJson(_deepConvert(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Cache verify account response
  Future<void> cacheVerifyAccountResponse(
    VerifyAccountResponse response,
  ) async {
    await _authBox.put(_verifyAccountCacheKey, response.toJson());
  }

  /// Get cached verify account response
  VerifyAccountResponse? getCachedVerifyAccountResponse() {
    final json = _authBox.get(_verifyAccountCacheKey);
    if (json != null && json is Map) {
      try {
        return VerifyAccountResponse.fromJson(Map<String, dynamic>.from(json));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Clear all auth cache
  Future<void> clearCache() async {
    await _authBox.clear();
  }

  /// Clear login cache only
  Future<void> clearLoginCache() async {
    await _authBox.delete(_loginCacheKey);
  }

  /// Clear verify account cache only
  Future<void> clearVerifyAccountCache() async {
    await _authBox.delete(_verifyAccountCacheKey);
  }

  /// Check if there's cached data
  bool hasCache() {
    return _authBox.isNotEmpty;
  }

  Map<String, dynamic> _deepConvert(Map map) {
    return map.map((key, value) {
      if (value is Map) return MapEntry(key.toString(), _deepConvert(value));
      if (value is List) return MapEntry(key.toString(), _deepConvertList(value));
      return MapEntry(key.toString(), value);
    });
  }

  List _deepConvertList(List list) {
    return list.map((e) {
      if (e is Map) return _deepConvert(e);
      if (e is List) return _deepConvertList(e);
      return e;
    }).toList();
  }

  /// Get userId from cached login response
  int? getUserId() {
    final loginResponse = getCachedLoginResponse();
    if (loginResponse != null && loginResponse.loginData != null) {
      final userId = loginResponse.loginData!.userId;
      if (userId is int) {
        return userId;
      } else if (userId != null) {
        return int.tryParse(userId.toString());
      }
    }
    return null;
  }

  /// Get username from cached login response
  String? getUsername() {
    final loginResponse = getCachedLoginResponse();
    if (loginResponse != null && loginResponse.loginData != null) {
      final username = loginResponse.loginData!.username;
      return username?.toString();
    }
    return null;
  }

  /// Get user email from cached login response
  String? getUserEmail() {
    final loginResponse = getCachedLoginResponse();
    if (loginResponse != null && loginResponse.loginData != null) {
      final email = loginResponse.loginData!.userEmail;
      return email?.toString();
    }
    return null;
  }
}
