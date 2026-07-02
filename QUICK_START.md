# 🚀 Quick Start Guide - Network Layer

## ✅ What's Already Done

Your network layer is **production-ready**! All critical and recommended features are implemented:

✅ Dio client with 5 interceptors  
✅ Auto token injection  
✅ Auto token refresh on 401  
✅ Retry on network failures  
✅ Centralized error handling  
✅ Secure token storage  
✅ Global logout handler  
✅ Dependency injection setup  
✅ Auth models created  

---

## 📋 How to Use

### 1️⃣ Login Example

```dart
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Network/api_service.dart';
import 'package:runnerapp/core/Network/token_manager.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';

// In your repository or cubit:
Future<void> login(String email, String password) async {
  try {
    // Get API service from DI (use 'authApi' for login - no interceptors)
    final apiService = getIt<ApiService>(instanceName: 'authApi');
    
    // Make login request
    final response = await apiService.login(
      LoginRequestBody(email: email, password: password),
    );
    
    // Save tokens (automatically used by AuthInterceptor)
    if (response.data != null) {
      await TokenManager.saveTokens(
        accessToken: response.data!.token,
        refreshToken: response.data!.refreshToken ?? '',
      );
    }
    
    // Navigate to home or emit success state
    print('✅ Login successful: ${response.data?.username}');
    
  } catch (e) {
    // ErrorInterceptor already transformed this to ErrorHandler
    final error = ErrorHandler.fromException(e);
    print('❌ Login failed: ${error.error.message}');
  }
}
```

### 2️⃣ Making Authenticated Requests

```dart
// For all other requests (non-auth), use regular ApiService
final apiService = getIt<ApiService>();

// Token is AUTOMATICALLY injected by AuthInterceptor
final profile = await apiService.getProfile();

// If token expires (401), RefreshTokenInterceptor:
// 1. Automatically refreshes the token
// 2. Retries your request with new token
// 3. You don't need to do anything!
```

### 3️⃣ Logout

```dart
import 'package:runnerapp/core/Network/logout_handler.dart';

// Call from anywhere in your app:
await LogoutHandler.logout();

// This will:
// ✅ Clear all tokens from secure storage
// ✅ Navigate to login screen
// ✅ Clear navigation stack
```

### 4️⃣ Check if User is Logged In

```dart
import 'package:runnerapp/core/Network/token_manager.dart';

final isLoggedIn = await TokenManager.hasAccessToken();
if (isLoggedIn) {
  // User has token, navigate to home
} else {
  // No token, show login
}
```

---

## 🎯 Adding New API Endpoints

### Step 1: Add endpoint to `api_constants.dart`
```dart
// lib/core/Network/api_constants.dart
static const String getProfile = "user/profile";
static const String updateProfile = "user/profile/update";
```

### Step 2: Add method to `api_service.dart`
```dart
// lib/core/Network/api_service.dart
@GET(ApiConstants.getProfile)
Future<ProfileResponse> getProfile();

@PUT(ApiConstants.updateProfile)
Future<ProfileResponse> updateProfile(@Body() UpdateProfileRequest request);
```

### Step 3: Create models (if needed)
```dart
// lib/Feature/Profile/data/models/profile_response.dart
@JsonSerializable()
class ProfileResponse {
  final String name;
  final String email;
  
  ProfileResponse({required this.name, required this.email});
  
  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
      
  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);
}
```

### Step 4: Run code generator
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 5: Use in your repository
```dart
final result = await _apiService.getProfile();
```

**That's it!** Token injection, refresh, retry, and error handling are all automatic. 🎉

---

## 🔍 Debugging

### Enable Detailed Logs (Already Active in Debug Mode)
All requests, responses, and errors are automatically logged in **debug mode only**.

Look for these in your console:
- 🔓 Public endpoint detection
- 🔐 Token injection
- 🔄 Token refresh attempts
- ❌ API errors
- 🔄 Retry attempts

### Check Token Status
```dart
final token = await TokenManager.getAccessToken();
print('Current token: $token');

final hasToken = await TokenManager.hasAccessToken();
print('Has token: $hasToken');
```

---

## ⚠️ Important Notes

### 1. Use Correct API Service for Auth
```dart
// ❌ WRONG - Uses interceptors (will cause issues)
final apiService = getIt<ApiService>();
await apiService.login(request);

// ✅ CORRECT - No interceptors for auth endpoints
final apiService = getIt<ApiService>(instanceName: 'authApi');
await apiService.login(request);
```

### 2. Public Endpoints
If you have other public endpoints (no auth required), add them to the list:

```dart
// lib/core/Network/api_constants.dart
static const List<String> publicEndpoints = [
  login,
  signup,
  forgotPassword,  // ← Add here
];
```

### 3. Token Refresh Endpoint
Make sure your backend implements the refresh endpoint:
- **URL:** `POST /auth/refresh-token`
- **Request:** `{ "refresh_token": "..." }`
- **Response:** `{ "token": "...", "refresh_token": "..." }`

---

## 🧪 Testing

### Mock ApiService for Testing
```dart
import 'package:mockito/mockito.dart';
import 'package:runnerapp/core/DI/injection.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  setUp(() {
    // Reset DI
    resetDependencies();
    
    // Register mock
    final mockApi = MockApiService();
    getIt.registerSingleton<ApiService>(mockApi);
    
    // Setup mock behavior
    when(mockApi.login(any)).thenAnswer(
      (_) async => LoginResponse(/* ... */),
    );
  });
  
  test('Login success', () async {
    // Your test here
  });
}
```

---

## 📚 File Reference

| File | Purpose |
|------|---------|
| `dio_client.dart` | Main Dio with all interceptors |
| `auth_dio_client.dart` | Separate Dio for auth (no interceptors) |
| `token_manager.dart` | Save/get/clear tokens |
| `logout_handler.dart` | Global logout with navigation |
| `api_service.dart` | Retrofit API endpoints |
| `api_constants.dart` | Endpoint URLs |
| `api_result.dart` | Result/Either pattern |
| `api_error_handler.dart` | Error transformation |
| `interceptors/auth_interceptor.dart` | Inject Bearer token |
| `interceptors/refresh_token_interceptor.dart` | Auto-refresh on 401 |
| `interceptors/error_interceptor.dart` | Transform errors |
| `interceptors/retry_interceptor.dart` | Retry network failures |
| `interceptors/logging_interceptor.dart` | Debug logging |
| `injection.dart` | Dependency injection setup |

---

## 🆘 Troubleshooting

### "Token not being sent with requests"
- Check endpoint is not in `publicEndpoints` list
- Verify token is saved: `await TokenManager.getAccessToken()`
- Check logs for "🔐 Added auth token"

### "401 error not triggering refresh"
- Verify `RefreshTokenInterceptor` is registered in `dio_client.dart`
- Check refresh token exists: `await TokenManager.getRefreshToken()`
- Verify refresh endpoint URL is correct

### "Infinite refresh loop"
- This is prevented automatically
- Check logs for "🔴 Request already retried"
- Verify backend returns valid tokens

### "Not navigating to login on logout"
- Check `LogoutHandler.navigatorKey` is set in `MaterialApp`
- Verify navigator key is not null

---

## 🎓 Best Practices

✅ Always use `try-catch` for API calls  
✅ Use `ApiResult` pattern in repositories  
✅ Save tokens immediately after login  
✅ Use `authApi` instance for login/register  
✅ Use regular `ApiService` for authenticated requests  
✅ Call `LogoutHandler.logout()` when user logs out  
✅ Add new endpoints to `api_service.dart`  
✅ Run build_runner after adding models  

---

## 🚀 You're Ready!

Everything is set up and ready to use. Just implement your:
1. UI screens (login, home, etc.)
2. Cubits/BLoCs for state management
3. Repositories to use the `ApiService`
4. Use cases (optional but recommended)

The network layer will handle everything else automatically! 🎉

---

**Need help?** Check `IMPLEMENTATION_SUMMARY.md` for detailed info or `lib/core/Network/README.md` for advanced usage.
