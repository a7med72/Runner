import 'package:runnerapp/core/Network/api_error_handler.dart';
import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/core/Network/api_service.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService _apiService;

  AuthRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<VerifyAccountResponse>> verifyAccount(
    VerifyAccountRequest request,
  ) async {
    try {
      print(
        '📤 Calling verifyAccount API: username=${request.username}, appName=${request.appName}',
      );

      final response = await _apiService.verifyAccount(
        request.username,
        request.appName,
      );

      print(
        '✅ API Response received: isPassed=${response.isPassed}, message=${response.message}',
      );
      print('✅ Data: ${response.data}');

      return ApiResult.success(response);
    } catch (error, stackTrace) {
      print('❌ Error in verifyAccount repository:');
      print('   Error: $error');
      print('   Type: ${error.runtimeType}');
      print('   StackTrace: $stackTrace');

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<LoginResponse>> login(LoginRequestBody request) async {
    try {
      print(
        '📤 Calling login API: username=${request.username}, appName=${request.appName}',
      );

      final response = await _apiService.login(request);

      print(
        '✅ Login API Response received: isPassed=${response.isPassed}, message=${response.message}',
      );
      print('✅ Data: ${response.data}');

      return ApiResult.success(response);
    } catch (error, stackTrace) {
      print('❌ Error in login repository:');
      print('   Error: $error');
      print('   Type: ${error.runtimeType}');
      print('   StackTrace: $stackTrace');

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<void>> logout(String userName) async {
    try {
      print('📤 Calling logout API: userName=$userName');

      await _apiService.logout(userName);

      print('✅ Logout successful');
      return const ApiResult.success(null);
    } catch (error, stackTrace) {
      print('❌ Error in logout repository:');
      print('   Error: $error');
      print('   Type: ${error.runtimeType}');
      print('   StackTrace: $stackTrace');

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
