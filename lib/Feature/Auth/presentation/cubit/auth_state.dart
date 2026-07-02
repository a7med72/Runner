part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;

  const factory AuthState.loading() = _Loading;

  const factory AuthState.verifySuccess(VerifyAccountResponse response) =
      _VerifySuccess;

  const factory AuthState.loginSuccess(LoginResponse response) = _LoginSuccess;

  const factory AuthState.logoutSuccess() = _LogoutSuccess;

  const factory AuthState.error(String message) = _Error;
}
