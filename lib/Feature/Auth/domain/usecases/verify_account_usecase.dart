import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';

class VerifyAccountUseCase {
  final AuthRepository _repository;

  VerifyAccountUseCase(this._repository);

  Future<ApiResult<VerifyAccountResponse>> call(
    VerifyAccountRequest request,
  ) async {
    return await _repository.verifyAccount(request);
  }
}
