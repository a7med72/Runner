import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:runnerapp/core/Network/api_constants.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/refresh_token_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/refresh_token_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET(ApiConstants.verify)
  Future<VerifyAccountResponse> verifyAccount(
    @Query('Username') String username,
    @Query('appName') String appName,
  );

  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequestBody loginRequestBody);

  @POST(ApiConstants.refreshToken)
  Future<RefreshTokenResponse> refreshToken(
    @Body() RefreshTokenRequest refreshTokenRequest,
  );

  @POST(ApiConstants.logout)
  Future<VerifyAccountResponse> logout(@Query('UserName')String UserName);
}
