import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/core/Network/api_error_handler.dart';
import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/core/Network/api_service.dart';
import 'package:runnerapp/core/Network/token_manager.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._apiService, this._localDataSource);

  @override
  Future<ApiResult<VerifyAccountResponse>> verifyAccount(
    VerifyAccountRequest request,
  ) async {
    try {
      debugPrint(
        '📤 Calling verifyAccount API: username=${request.username}, appName=${request.appName}',
      );

      final response = await _apiService.verifyAccount(
        request.username,
        request.appName,
      );

      debugPrint(
        '✅ API Response received: isPassed=${response.isPassed}, message=${response.message}',
      );
      debugPrint('✅ Data: ${response.data}');

      // Cache the response for offline use
      if (response.isPassed) {
        await _localDataSource.cacheVerifyAccountResponse(response);
        debugPrint('💾 Cached verify account response');
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint('❌ Error in verifyAccount repository:');
      debugPrint('   Error: $error');
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error - trying cached data...');

        final cachedResponse = _localDataSource
            .getCachedVerifyAccountResponse();
        if (cachedResponse != null) {
          debugPrint('✅ Returning cached verify account response');
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<LoginResponse>> login(LoginRequestBody request) async {
    try {
      debugPrint(
        '📤 Calling login API: username=${request.username}, appName=${request.appName}',
      );

      final response = await _apiService.login(request);

      debugPrint(
        '✅ Login API Response received: isPassed=${response.isPassed}, message=${response.message}',
      );
      debugPrint('✅ Data: ${response.data}');

      // Cache the response and save token for offline use
      if (response.isPassed) {
        await _localDataSource.cacheLoginResponse(response);
        debugPrint('💾 Cached login response');

        // Save token to secure storage - check both resetToken and token fields
        final token = response.token;
        debugPrint(
          '🔍 Extracted token from response: ${token != null ? "✅ Found" : "❌ Not found"}',
        );
        if (token != null && token.isNotEmpty) {
          await TokenManager.saveAccessToken(token);
          debugPrint('🔐 Saved access token to secure storage');

          // Verify token was saved
          final savedToken = await TokenManager.getAccessToken();
          debugPrint(
            '✅ Verified token in storage: ${savedToken != null && savedToken.isNotEmpty ? "Success" : "Failed"}',
          );
        } else {
          debugPrint('⚠️ Warning: No token found in login response data');
          debugPrint('⚠️ Response data: ${response.data}');
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint('❌ Error in login repository:');
      debugPrint('   Error: $error');
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error - trying cached data...');

        final cachedResponse = _localDataSource.getCachedLoginResponse();
        if (cachedResponse != null) {
          debugPrint('✅ Returning cached login response');
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<void>> logout(String userName) async {
    try {
      debugPrint('📤 Calling logout API: userName=$userName');

      await _apiService.logout(userName);

      // Clear cache and tokens on logout
      await _localDataSource.clearCache();
      await TokenManager.clearTokens();
      debugPrint('🗑️ Cleared auth cache and tokens');

      debugPrint('✅ Logout successful');
      return const ApiResult.success(null);
    } catch (error) {
      debugPrint('❌ Error in logout repository:');
      debugPrint('   Error: $error');
      debugPrint('   Type: ${error.runtimeType}');

      // Clear cache and tokens even if logout fails
      await _localDataSource.clearCache();
      await TokenManager.clearTokens();
      debugPrint('🗑️ Cleared auth cache and tokens (after error)');

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
