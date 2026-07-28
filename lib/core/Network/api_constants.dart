class ApiConstants {
  static const String apiBaseUrl = "https://dynamico.cloud/api.beyti/";

  // For DioClient backward compatibility
  static const String baseUrl = apiBaseUrl;
  static const String v = "api";

  static const String v2 = "api2";

  // Auth endpoints
  static const String verify = "$v/Auth/VerifyAccountAuth";
  static const String login = "$v/Auth/Login";
  static const String refreshToken = "$v/Auth/refresh-token";
  static const String logout = "$v/Auth/logout";
  static const String planner = "$v/Plans/GetPlans";
  static const String notification = "$v/Notification/GetNotifications";

  static const String collection = "$v/Category/GetCategoryChecklists";
  static const String checklistRecords = "$v/ChecklistRecords/ReadFormRecords";
  static const String checklistAccess = "$v/Checklist/GetChecklistUserAccess";
  static const String editCheckList = "$v/ChecklistRecords/EditChecklistRecord";
  static const String saveFormRecord = "$v/ChecklistRecords/SaveFormRecord";
  static const String visitTypesGetList = "$v2/Visit%20Types/GetList";

  // Category endpoints
  static const String categories = "$v/Category/GetUserCategories";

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
