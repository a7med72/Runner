import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<ApiResult<LoginResponse>> call(LoginRequestBody request) async {
    return await _repository.login(request);
  }
}
