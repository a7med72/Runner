import 'package:runnerapp/core/Network/api_result.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<ApiResult<void>> call(String userName) async {
    return await _repository.logout(userName);
  }
}
