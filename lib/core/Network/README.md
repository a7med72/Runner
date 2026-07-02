# Network Layer Documentation

## Overview

This network layer is production-ready and follows Clean Architecture principles with advanced features including automatic token refresh, retry logic, and centralized error handling.

## Architecture

```
Network Layer
├── dio_client.dart              # Main Dio instance with all interceptors
├── auth_dio_client.dart         # Separate Dio for auth endpoints (no interceptors)
├── api_service.dart             # Retrofit API service definition
├── token_manager.dart           # Secure token storage and management
├── logout_handler.dart          # Global logout with navigation
├── api_constants.dart           # API endpoints and public endpoint list
├── api_error_handler.dart       # DioException → ErrorHandler transformation
├── api_error_model.dart         # Error model
├── api_result.dart              # Result/Either pattern with Freezed
└── interceptors/
    ├── auth_interceptor.dart            # Injects Bearer token
    ├── refresh_token_interceptor.dart   # Auto-refresh on 401
    ├── error_interceptor.dart           # Centralizes error handling
    ├── retry_interceptor.dart           # Retries network failures
    └── logging_interceptor.dart         # Debug logging (pretty_dio_logger)
```

## Features

### ✅ Authentication
- Automatic Bearer token injection
- Skips public endpoints (login, register)
- Secure token storage using FlutterSecureStorage
- Access token + refresh token support

### ✅ Token Refresh
- Automatic refresh on 401 Unauthorized
- Prevents infinite refresh loops (max 1 retry per request)
- Prevents duplicate refresh requests (single refresh for multiple 401s)
- Queues pending requests during refresh
- Retries original request with new token
- Auto-logout if refresh fails

### ✅ Error Handling
- Converts all DioException to ErrorHandler
- Centralized error transformation
- Proper error messages for each error type
- Debug logging of errors

### ✅ Retry Logic
- Retries network failures only (timeout, connection errors)
- Does NOT retry 4xx/5xx errors
- Exponential backoff (1s, 2s, 4s)
- Configurable max retries (default: 3)

### ✅ Logging
- Uses pretty_dio_logger for readable logs
- Only active in debug mode
- Logs requests, responses, errors
- Configurable verbosity

### ✅ Logout Handling
- Global logout handler with navigation
- Clears all tokens securely
- Navigates to login screen
- Clears navigation stack

### ✅ Dependency Injection
- Get_it service locator setup
- Singleton Dio instances
- Easy to mock for testing

## Usage

### 1. Setup (Already done in main.dart)

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies(); // Initialize DI
  runApp(MyApp());
}
```

### 2. Using ApiService

```dart
// Get from DI container
final apiService = getIt<ApiService>();

// Make API call
try {
  final response = await apiService.login(
    LoginRequestBody(email: email, password: password),
  );
  // Handle success
} catch (e) {
  final error = ErrorHandler.fromException(e);
  // Handle error
}
```

### 3. Token Management

```dart
// Save tokens after login
await TokenManager.saveTokens(
  accessToken: response.token,
  refreshToken: response.refreshToken,
);

// Get access token
final token = await TokenManager.getAccessToken();

// Check if logged in
final isLoggedIn = await TokenManager.hasAccessToken();

// Logout
await LogoutHandler.logout(); // Clears tokens + navigates to login
```

### 4. Adding New Endpoints

```dart
// 1. Add endpoint to api_constants.dart
static const String getProfile = "user/profile";

// 2. Add to ApiService
@GET(ApiConstants.getProfile)
Future<ProfileResponse> getProfile();

// 3. If public endpoint, add to publicEndpoints list
static const List<String> publicEndpoints = [
  login,
  signup,
  getProfile, // if public
];

// 4. Run code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Handling Errors in UI

```dart
// In repository
Future<ApiResult<LoginResponse>> login(LoginRequestBody request) async {
  try {
    final response = await _apiService.login(request);
    return ApiResult.success(response);
  } catch (e) {
    final error = ErrorHandler.fromException(e);
    return ApiResult.failure(error);
  }
}

// In Cubit/BLoC
final result = await _loginUseCase(request);
result.when(
  success: (data) {
    // Handle success
    emit(LoginSuccess(data));
  },
  failure: (error) {
    // Handle error
    emit(LoginError(error.error.message));
  },
);
```

## Interceptor Order

Interceptors are executed in this order:

**For Requests (top → bottom):**
1. RetryInterceptor
2. AuthInterceptor (adds Bearer token)
3. RefreshTokenInterceptor
4. ErrorInterceptor
5. LoggingInterceptor

**For Responses/Errors (bottom → top):**
1. LoggingInterceptor (logs first)
2. ErrorInterceptor (transforms errors)
3. RefreshTokenInterceptor (handles 401, refreshes token)
4. AuthInterceptor
5. RetryInterceptor (retries if needed)

## Security Features

### ✅ Token Security
- Tokens stored in FlutterSecureStorage (encrypted)
- Never logged in production (only debug mode)
- Automatic token cleanup on logout

### ✅ Prevent Attacks
- No Authorization header on public endpoints
- Prevents infinite refresh loops
- Prevents duplicate refresh requests
- Automatic logout on refresh failure

### ✅ Network Security
- SSL/TLS by default (Dio)
- Certificate pinning can be added if needed
- Timeout protection (30s default)

## Testing

### Mock DioClient
```dart
// In test setup
final mockDio = MockDio();
getIt.registerSingleton<DioClient>(
  DioClient()..dio = mockDio,
);
```

### Mock ApiService
```dart
final mockApiService = MockApiService();
getIt.registerSingleton<ApiService>(mockApiService);
```

## Troubleshooting

### Issue: 401 errors not triggering refresh
- Check that RefreshTokenInterceptor is registered
- Verify refresh token exists in storage
- Check refresh endpoint is correct

### Issue: Infinite refresh loop
- Check that requests are marked as retried (_retryKey)
- Verify max retry logic is working
- Ensure refresh endpoint doesn't require auth token

### Issue: Token not added to requests
- Check that endpoint is not in publicEndpoints list
- Verify AuthInterceptor is registered
- Ensure token is saved correctly

### Issue: Logout not navigating
- Check that LogoutHandler.navigatorKey is set in MaterialApp
- Verify navigatorKey is not null

## Future Enhancements (Optional)

### 1. Certificate Pinning
```dart
dio.httpClientAdapter = IOHttpClientAdapter(
  createHttpClient: () {
    final client = HttpClient();
    client.badCertificateCallback = (cert, host, port) => false;
    return client;
  },
);
```

### 2. Offline Caching (Hive)
- Cache responses for offline use
- Replay failed requests when back online

### 3. Request Cancellation
```dart
final cancelToken = CancelToken();
await apiService.getData(cancelToken);
cancelToken.cancel(); // Cancel request
```

### 4. Multi-environment Support
```dart
// Create .env files for dev/staging/prod
// Use flutter_dotenv package
static const String baseUrl = dotenv.env['API_BASE_URL'];
```

## Code Quality

✅ Follows SOLID principles  
✅ Clean Architecture  
✅ Dependency Injection  
✅ Testable (mockable)  
✅ Production-ready  
✅ Well-documented  
✅ Type-safe  
✅ Error-resilient  

## Support

For questions or issues, refer to:
- Dio documentation: https://pub.dev/packages/dio
- Retrofit documentation: https://pub.dev/packages/retrofit
- GetIt documentation: https://pub.dev/packages/get_it
