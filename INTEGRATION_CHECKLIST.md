# Auth Integration Checklist

## ✅ Completed Steps

- [x] Created domain repository interface (`AuthRepository`)
- [x] Created data repository implementation (`AuthRepositoryImpl`)
- [x] Created use cases (Verify, Login, Logout)
- [x] Implemented `AuthCubit` with state management
- [x] Added verify endpoint to `ApiService`
- [x] Registered all dependencies in DI container
- [x] Generated all required files with `build_runner`
- [x] Fixed all compilation errors
- [x] Documentation created

## 🔜 Next Steps to Integrate into Your App

### 1. Update Main.dart (if not already done)
```dart
import 'package:runnerapp/core/DI/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await initializeDependencies();
  
  runApp(const MyApp());
}
```

### 2. Update Your Login Page

Add this to your `Login` widget in `lib/Feature/Auth/presentation/pages/login.dart`:

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';

class Login extends StatelessWidget {
  Login({super.key});
  
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          state.map(
            initial: (_) {},
            loading: (_) {
              // Show loading dialog or indicator
            },
            verifySuccess: (success) {
              // Handle verify success
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Email verified: ${success.response.message}')),
              );
            },
            loginSuccess: (success) {
              // Save token and navigate to home
              Navigator.pushReplacementNamed(context, Routre.navigationBar);
            },
            logoutSuccess: (_) {},
            error: (error) {
              // Show error message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(error.message),
                  backgroundColor: Colors.red,
                ),
              );
            },
          );
        },
        builder: (context, state) {
          final isLoading = state is _Loading;
          
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Image.asset('assets/images/icon.png'),
                    10.vh,
                    Form(
                      child: Column(
                        children: [
                          // Email field
                          TextFieldCustomer(
                            controller: controllerEmail,
                            validator: (value) {
                              return AppValidator.email(value);
                            },
                            hintText: context.tr("email"),
                          ),
                          10.vh,
                          // Password field
                          TextFieldCustomer(
                            controller: controllerPassword,
                            obscureText: true,
                            hintText: context.tr("password"),
                          ),
                          10.vh,
                          // Login button
                          ButtonCustomer(
                            onPressed: isLoading
                                ? null
                                : () {
                                    context.read<AuthCubit>().login(
                                          email: controllerEmail.text,
                                          password: controllerPassword.text,
                                        );
                                  },
                            child: isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text('Login'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
```

### 3. Add Verify Email Step (Optional)

If you want to add email verification before login:

```dart
// First step: Verify email
ElevatedButton(
  onPressed: () {
    context.read<AuthCubit>().verifyAccount(
      username: controllerEmail.text,
      appName: 'RunnerApp',
    );
  },
  child: Text('Verify Email'),
),
```

### 4. Store Token After Login

Add this dependency to handle token storage:
```yaml
# Already in pubspec.yaml
flutter_secure_storage: ^10.2.0
```

Then in your BlocListener:
```dart
loginSuccess: (success) async {
  // Save token to secure storage
  final storage = FlutterSecureStorage();
  await storage.write(key: 'auth_token', value: success.response.data?.token);
  await storage.write(key: 'refresh_token', value: success.response.data?.refreshToken);
  
  // Navigate to home
  Navigator.pushReplacementNamed(context, Routre.navigationBar);
},
```

### 5. Check for Saved Token on App Start

In your main widget or splash screen:
```dart
Future<void> checkAuthStatus() async {
  final storage = FlutterSecureStorage();
  final token = await storage.read(key: 'auth_token');
  
  if (token != null) {
    // User is logged in, go to home
    Navigator.pushReplacementNamed(context, Routre.navigationBar);
  } else {
    // User is not logged in, go to login
    Navigator.pushReplacementNamed(context, Routre.login);
  }
}
```

### 6. Logout Implementation

When user wants to logout:
```dart
ElevatedButton(
  onPressed: () {
    context.read<AuthCubit>().logout();
  },
  child: Text('Logout'),
),

// In BlocListener:
logoutSuccess: (_) async {
  // Clear stored tokens
  final storage = FlutterSecureStorage();
  await storage.delete(key: 'auth_token');
  await storage.delete(key: 'refresh_token');
  
  // Navigate to login
  Navigator.pushReplacementNamed(context, Routre.login);
},
```

## 🔍 Testing Checklist

- [ ] Test verify account with valid email
- [ ] Test verify account with invalid email
- [ ] Test login with valid credentials
- [ ] Test login with invalid credentials
- [ ] Test error handling (no internet, server error)
- [ ] Test token storage after login
- [ ] Test auto-login on app restart
- [ ] Test logout functionality

## 📦 Required Imports

Make sure these are in your files:

```dart
// For BLoC
import 'package:flutter_bloc/flutter_bloc.dart';

// For DI
import 'package:runnerapp/core/DI/injection.dart';

// For Auth Cubit
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';

// For Routes
import 'package:runnerapp/core/Routing/routres.dart';

// For Secure Storage
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
```

## 🐛 Common Issues & Solutions

### Issue 1: "getIt is not registered"
**Solution:** Make sure you called `await initializeDependencies()` in `main()` before `runApp()`.

### Issue 2: "No MaterialLocalizations found"
**Solution:** Wrap your widget tree with `MaterialApp` or ensure proper context.

### Issue 3: "BlocProvider not found"
**Solution:** Make sure you wrapped your widget with `BlocProvider`.

### Issue 4: Build runner not generating files
**Solution:** Run `flutter pub run build_runner build --delete-conflicting-outputs`

## 📞 API Endpoint Configuration

Verify your API base URL in `lib/core/Network/api_constants.dart`:
```dart
static const String apiBaseUrl = "https://dynamico.cloud/api.beyti/api/";
```

Endpoints being used:
- Verify: `POST /VerifyAccountAuth`
- Login: `POST /auth/register`
- Logout: `POST /auth/logout`

## ✨ You're All Set!

Follow the steps above to integrate the authentication system into your app. The repository pattern is complete and ready to use.

For detailed usage examples, see `lib/Feature/Auth/README.md`.
