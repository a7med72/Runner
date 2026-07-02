# API Endpoint Fix - Verify Account

## Issue Found

The `verifyAccount` API was incorrectly implemented as:
- ❌ **POST** request with body
- ❌ Endpoint: `VerifyAccountAuth`

But the actual API uses:
- ✅ **GET** request with query parameters
- ✅ Endpoint: `Auth/VerifyAccountAuth`

## Example API Call

```
GET https://dynamico.cloud/api.beyti/api/Auth/VerifyAccountAuth?Username=2582585&appName=/beytiapp/login
```

## Changes Made

### 1. Updated API Constants
**File**: `lib/core/Network/api_constants.dart`

**Before:**
```dart
static const String verify = "VerifyAccountAuth";
```

**After:**
```dart
static const String verify = "Auth/VerifyAccountAuth";
```

### 2. Updated API Service
**File**: `lib/core/Network/api_service.dart`

**Before:**
```dart
@POST(ApiConstants.verify)
Future<VerifyAccountResponse> verifyAccount(
  @Body() VerifyAccountRequest verifyAccountRequest,
);
```

**After:**
```dart
@GET(ApiConstants.verify)
Future<VerifyAccountResponse> verifyAccount(
  @Query('Username') String username,
  @Query('appName') String appName,
);
```

### 3. Updated Repository Implementation
**File**: `lib/Feature/Auth/data/repositories/auth_repository_impl.dart`

**Before:**
```dart
final response = await _apiService.verifyAccount(request);
```

**After:**
```dart
final response = await _apiService.verifyAccount(
  request.username,
  request.appName,
);
```

### 4. Removed Unused Import
- Removed `valid_email_request.dart` import from `api_service.dart` since we're passing individual parameters now

## API Request Details

### HTTP Method
- **GET** (not POST)

### URL Structure
```
Base URL: https://dynamico.cloud/api.beyti/api/
Endpoint: Auth/VerifyAccountAuth
Full URL: https://dynamico.cloud/api.beyti/api/Auth/VerifyAccountAuth
```

### Query Parameters
| Parameter | Type | Example | Required |
|-----------|------|---------|----------|
| Username | String | "2582585" or "user@email.com" | Yes |
| appName | String | "/beytiapp/login" or "RunnerApp" | Yes |

### Example Request
```
GET /Auth/VerifyAccountAuth?Username=user@example.com&appName=RunnerApp
Host: dynamico.cloud
```

### Response
```json
{
  "data": {
    "authType": 1,
    "url": "...",
    "loginData": null
  },
  "isPassed": true,
  "message": "Success"
}
```

## Code Flow

### 1. User enters email in UI
```dart
// page_field_login.dart
context.read<AuthCubit>().verifyAccount(
  username: 'user@example.com',
  appName: 'RunnerApp',
);
```

### 2. Cubit calls use case
```dart
// auth_cubit.dart
final result = await _verifyAccountUseCase.call(request);
```

### 3. Use case calls repository
```dart
// verify_account_usecase.dart
return await _repository.verifyAccount(request);
```

### 4. Repository calls API service
```dart
// auth_repository_impl.dart
final response = await _apiService.verifyAccount(
  request.username,    // → Username query param
  request.appName,     // → appName query param
);
```

### 5. Retrofit generates HTTP call
```
GET https://dynamico.cloud/api.beyti/api/Auth/VerifyAccountAuth?Username=user@example.com&appName=RunnerApp
```

## Testing

### Test with cURL
```bash
curl -X GET "https://dynamico.cloud/api.beyti/api/Auth/VerifyAccountAuth?Username=2582585&appName=/beytiapp/login"
```

### Test in app
1. Enter email in login page
2. Click "Continue" button
3. Check network logs to see:
   - Method: GET
   - URL: `https://dynamico.cloud/api.beyti/api/Auth/VerifyAccountAuth`
   - Query params: Username and appName

## Verification Checklist

✅ API method changed from POST to GET
✅ Endpoint path updated to include `Auth/` prefix
✅ Parameters changed from body to query parameters
✅ Repository updated to extract username and appName from request
✅ Unused import removed
✅ Code regenerated with build_runner
✅ No compilation errors

## Notes

- The `VerifyAccountRequest` model is still used in the domain/use case layer for consistency
- Only the API service layer was changed to use query parameters
- This maintains clean architecture - domain layer doesn't care about HTTP details
- The appName in the example is `/beytiapp/login` but you can use any string like "RunnerApp"

## Related Files

- `lib/core/Network/api_constants.dart` - API endpoint paths
- `lib/core/Network/api_service.dart` - Retrofit API definitions
- `lib/Feature/Auth/data/repositories/auth_repository_impl.dart` - Repository implementation
- `lib/Feature/Auth/domain/usecases/verify_account_usecase.dart` - Use case (no changes)
- `lib/Feature/Auth/presentation/cubit/auth_cubit.dart` - Cubit (no changes)

---

## ✅ Fix Complete!

The API is now correctly configured to match your actual endpoint. The app will now make GET requests with query parameters instead of POST requests with body.
