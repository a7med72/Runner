class ApiConstants {
  static const String apiBaseUrl = "https://dynamico.cloud/api.beyti/api/";

  // For DioClient backward compatibility
  static const String baseUrl = apiBaseUrl;

  // Auth endpoints
  static const String verify = "Auth/VerifyAccountAuth";
  static const String login = "auth/Login";
  static const String refreshToken = "auth/refresh-token";
  static const String logout = "Auth/logout";

  // Public endpoints (no authentication required)
  static const List<String> publicEndpoints = [login, verify];
}

class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String unknownError = "unknownError";
  static const String timeoutError = "timeoutError";
  static const String defaultError = "defaultError";
  static const String cacheError = "cacheError";
  static const String noInternetError = "noInternetError";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}
