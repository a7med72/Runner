import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';

abstract class AuthRepository {
  Future<ApiResult<VerifyAccountResponse>> verifyAccount(
    VerifyAccountRequest request,
  );

  Future<ApiResult<LoginResponse>> login(LoginRequestBody request);

  Future<ApiResult<void>> logout(String userName);
}
