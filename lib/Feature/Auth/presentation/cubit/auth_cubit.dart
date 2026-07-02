import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_response.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_request.dart';
import 'package:runnerapp/Feature/Auth/data/models/valid_email_response.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/login_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/logout_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/verify_account_usecase.dart';

import '../../../../core/Network/api_result.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  final VerifyAccountUseCase _verifyAccountUseCase;
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthCubit(this._verifyAccountUseCase, this._loginUseCase, this._logoutUseCase)
    : super(const AuthState.initial());

  /// Verify account with username and app name
  Future<void> verifyAccount({
    required String username,
    required String appName,
  }) async {
    emit(const AuthState.loading());

    final request = VerifyAccountRequest(username: username, appName: appName);

    final result = await _verifyAccountUseCase.call(request);

    result.map(
      success: (success) {
        print(
          '✅ Verify Success: isPassed=${success.data.isPassed}, message=${success.data.message}',
        );
        emit(AuthState.verifySuccess(success.data));
      },
      failure: (failure) {
        print('❌ Verify Failure: ${failure.errorHandler.error.message}');
        emit(AuthState.error(failure.errorHandler.error.message));
      },
    );
  }

  /// Login with email and password
  Future<void> login({
    required String email,
    required String password,
    required String appName,
  }) async {
    emit(const AuthState.loading());

    final request = LoginRequestBody(
      username: email,
      password: password,
      appName: appName,
    );

    final result = await _loginUseCase.call(request);

    result.map(
      success: (success) {
        emit(AuthState.loginSuccess(success.data));
      },
      failure: (failure) {
        emit(AuthState.error(failure.errorHandler.error.message));
      },
    );
  }

  /// Logout current user
  Future<void> logout(String userName) async {
    emit(const AuthState.loading());

    final result = await _logoutUseCase.call(userName);

    result.map(
      success: (_) {
        emit(const AuthState.logoutSuccess());
      },
      failure: (failure) {
        emit(AuthState.error(failure.errorHandler.error.message));
      },
    );
  }
}
