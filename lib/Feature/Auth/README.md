# Auth Feature

This feature implements authentication functionality including email verification and login.

## Architecture

Following Clean Architecture pattern:

```
Feature/Auth/
├── data/
│   ├── models/           # Data models with JSON serialization
│   └── repositories/     # Repository implementations
├── domain/
│   ├── repositories/     # Repository interfaces
│   └── usecases/        # Business logic
└── presentation/
    ├── cubit/           # State management
    ├── pages/           # UI screens
    └── widgets/         # Reusable widgets
```

## API Endpoints

Defined in `core/Network/api_constants.dart`:

- **Verify Account**: `POST /VerifyAccountAuth`
  - Request: `VerifyAccountRequest` (username, appName)
  - Response: `VerifyAccountResponse` (authType, url, loginData)

- **Login**: `POST /auth/register`
  - Request: `LoginRequestBody` (email, password)
  - Response: `LoginResponse` (token, refreshToken, user data)

- **Logout**: `POST /auth/logout`

## Usage Examples

### 1. Using the Cubit in a Widget

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: LoginForm(),
    );
  }
}

class LoginForm extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {
            // Show loading indicator
          },
          verifySuccess: (response) {
            // Handle verify success
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Verification successful!')),
            );
          },
          loginSuccess: (response) {
            // Handle login success - navigate to home
            Navigator.pushReplacementNamed(context, '/home');
          },
          logoutSuccess: () {
            // Handle logout success
            Navigator.pushReplacementNamed(context, '/login');
          },
          error: (message) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state is _Loading;

        return Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      context.read<AuthCubit>().login(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                    },
              child: isLoading
                  ? CircularProgressIndicator()
                  : Text('Login'),
            ),
          ],
        );
      },
    );
  }
}
```

### 2. Verify Account Email

```dart
// In your widget
context.read<AuthCubit>().verifyAccount(
  username: 'user@example.com',
  appName: 'MyApp',
);
```

### 3. Login

```dart
// In your widget
context.read<AuthCubit>().login(
  email: 'user@example.com',
  password: 'password123',
);
```

### 4. Logout

```dart
// In your widget
context.read<AuthCubit>().logout();
```

### 5. Using Repository Directly (without Cubit)

```dart
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/login_usecase.dart';
import 'package:runnerapp/Feature/Auth/data/models/login_request_body.dart';

// Get use case from DI
final loginUseCase = getIt<LoginUseCase>();

// Call use case
final result = await loginUseCase.call(
  LoginRequestBody(
    email: 'user@example.com',
    password: 'password123',
  ),
);

// Handle result
result.when(
  success: (response) {
    print('Login successful: ${response.data?.token}');
  },
  failure: (error) {
    print('Login failed: ${error.apiErrorModel.message}');
  },
);
```

## Dependency Injection

All dependencies are registered in `core/DI/injection.dart`:

- **Repository**: `AuthRepository` → `AuthRepositoryImpl`
- **Use Cases**: `VerifyAccountUseCase`, `LoginUseCase`, `LogoutUseCase`
- **Cubit**: `AuthCubit`

Access via `getIt<T>()`:

```dart
final authCubit = getIt<AuthCubit>();
final loginUseCase = getIt<LoginUseCase>();
final authRepository = getIt<AuthRepository>();
```

## State Management

The `AuthCubit` manages the following states:

- `initial()` - Initial state
- `loading()` - During API calls
- `verifySuccess(response)` - After successful verification
- `loginSuccess(response)` - After successful login
- `logoutSuccess()` - After successful logout
- `error(message)` - When an error occurs

## Models

### Request Models

- `VerifyAccountRequest`: username, appName
- `LoginRequestBody`: email, password

### Response Models

- `VerifyAccountResponse`: data (authType, url, loginData), isPassed, message
- `LoginResponse`: message, data (token, refreshToken, username, email), status, code

## Error Handling

All API errors are handled through `ApiResult<T>`:

- `Success<T>`: Contains successful response data
- `Failure<T>`: Contains `ErrorHandler` with error details

Errors are automatically caught in repository and converted to `ApiResult.failure`.
