import 'package:dio/dio.dart';

import 'api_constants.dart';
import 'api_error_model.dart';

enum ErrorType {
  noContent,
  badRequest,
  unauthorized,
  forbidden,
  notFound,
  internalServerError,

  connectTimeout,
  sendTimeout,
  receiveTimeout,
  cancelled,
  cache,

  noInternet,
  unknown,
}

extension ErrorTypeMapper on ErrorType {
  ApiErrorModel get failure {
    switch (this) {
      case ErrorType.noContent:
        return const ApiErrorModel(code: 201, message: ApiErrors.noContent);

      case ErrorType.badRequest:
        return const ApiErrorModel(
          code: 400,
          message: ApiErrors.badRequestError,
        );

      case ErrorType.unauthorized:
        return const ApiErrorModel(
          code: 401,
          message: ApiErrors.unauthorizedError,
        );

      case ErrorType.forbidden:
        return const ApiErrorModel(
          code: 403,
          message: ApiErrors.forbiddenError,
        );

      case ErrorType.notFound:
        return const ApiErrorModel(code: 404, message: ApiErrors.notFoundError);

      case ErrorType.internalServerError:
        return const ApiErrorModel(
          code: 500,
          message: ApiErrors.internalServerError,
        );

      case ErrorType.connectTimeout:
      case ErrorType.sendTimeout:
      case ErrorType.receiveTimeout:
        return const ApiErrorModel(code: -1, message: ApiErrors.timeoutError);

      case ErrorType.cancelled:
        return const ApiErrorModel(code: -2, message: ApiErrors.defaultError);

      case ErrorType.cache:
        return const ApiErrorModel(code: -5, message: ApiErrors.cacheError);

      case ErrorType.noInternet:
        return const ApiErrorModel(
          code: -6,
          message: ApiErrors.noInternetError,
        );

      case ErrorType.unknown:
        return const ApiErrorModel(code: -7, message: ApiErrors.defaultError);
    }
  }
}

class ErrorHandler implements Exception {
  final ApiErrorModel error;

  ErrorHandler(this.error);

  factory ErrorHandler.fromException(dynamic e) {
    print('🔍 ErrorHandler.fromException called with: ${e.runtimeType}');
    print('   Error details: $e');

    if (e is DioException) {
      print('   DioException type: ${e.type}');
      print('   Response status: ${e.response?.statusCode}');
      print('   Response data type: ${e.response?.data.runtimeType}');
      return ErrorHandler(_mapDioError(e));
    }

    print('   Not a DioException - returning unknown error');
    return ErrorHandler(ErrorType.unknown.failure);
  }
}

ApiErrorModel _mapDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return ErrorType.connectTimeout.failure;

    case DioExceptionType.sendTimeout:
      return ErrorType.sendTimeout.failure;

    case DioExceptionType.receiveTimeout:
      return ErrorType.receiveTimeout.failure;

    case DioExceptionType.cancel:
      return ErrorType.cancelled.failure;

    case DioExceptionType.connectionError:
      return ErrorType.noInternet.failure;

    case DioExceptionType.badCertificate:
      return ErrorType.unknown.failure;

    case DioExceptionType.badResponse:
      return _handleResponse(error.response);

    case DioExceptionType.transformTimeout:
      return ErrorType.receiveTimeout.failure;

    case DioExceptionType.unknown:
      return ErrorType.unknown.failure;
  }
}

ApiErrorModel _handleResponse(Response? response) {
  if (response == null) {
    return ErrorType.unknown.failure;
  }

  try {
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;

      // Check if response has 'message' field (like your verify API)
      if (data.containsKey('message') && data['message'] != null) {
        return ApiErrorModel(
          code: response.statusCode ?? -1,
          message: data['message'] as String,
        );
      }

      // Try to parse as ApiErrorModel
      return ApiErrorModel.fromJson(data);
    }
  } catch (e) {
    print('⚠️ Error parsing response body: $e');
  }

  switch (response.statusCode) {
    case 400:
      return ErrorType.badRequest.failure;

    case 401:
      return ErrorType.unauthorized.failure;

    case 403:
      return ErrorType.forbidden.failure;

    case 404:
      return ErrorType.notFound.failure;

    case 500:
      return ErrorType.internalServerError.failure;

    default:
      return ErrorType.unknown.failure;
  }
}

class ApiInternalStatus {
  static const success = 0;
  static const failure = 1;
}
