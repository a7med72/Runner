# Two-Step Login Implementation

## Overview

Implemented a two-step authentication flow in the login page:
1. **Step 1**: User enters email → System verifies via API
2. **Step 2**: If verified (`isPassed = true`), password field appears → User logs in

## How It Works

### Step 1: Email Verification

When the user first lands on the login page:
- Only the **email field** is shown
- Button text says **"Continue"**
- User enters email and clicks Continue
- System calls `verifyAccount` API with username and appName

### Step 2a: If `isPassed = true`

- Password field appears below email
- Green checkmark icon appears on email field
- Button text changes to **"Login"**
- "Change Email" button appears at bottom
- User enters password and clicks Login
- System calls `login` API

### Step 2b: If `isPassed = false`

- Error message shown in **Snackbar**
- Message comes from API response: `response.message`
- User stays on email field to retry
- Password field does NOT appear

## Architecture

✅ **No architecture changes**
- Uses existing `AuthCubit`
- Uses existing `verifyAccount` and `login` use cases
- Uses existing repository pattern

## UI Flow

```
┌─────────────────────────────┐
│   Email Field               │
│   [user@example.com     ]   │
│                             │
│   [Continue Button]         │
└─────────────────────────────┘
              │
              ▼ (Click Continue)
              │
        ┌─────┴─────┐
        │           │
  isPassed=true  isPassed=false
        │           │
        ▼           ▼
┌─────────────────  Show Error
│   Email ✓         in Snackbar
│   Password
│   Forgot?
│   [Login]
│   Change Email
└──────────────

```

## Code Changes

### File: `lib/Feature/Auth/presentation/widgets/page_field_login.dart`

#### Key Features:

1. **State Management**
   ```dart
   bool isEmailVerified = false; // Tracks if email passed verification
   ```

2. **Smart Button Handler**
   ```dart
   void _handleSubmit(BuildContext context) {
     if (!isEmailVerified) {
       // Step 1: Verify email
       context.read<AuthCubit>().verifyAccount(...);
     } else {
       // Step 2: Login
       context.read<AuthCubit>().login(...);
     }
   }
   ```

3. **Conditional UI**
   ```dart
   // Email always visible with checkmark when verified
   TextFieldCustomer(
     suffixIcon: isEmailVerified 
       ? Icon(Icons.check_circle, color: Colors.green) 
       : null,
   )

   // Password only shows after verification
   if (isEmailVerified) ...[
     TextFieldCustomer(obscureText: true, ...),
     // Forgot password link
     // Change email button
   ]
   ```

4. **BlocListener Logic**
   ```dart
   verifySuccess: (success) {
     if (success.response.isPassed) {
       setState(() { isEmailVerified = true; }); // Show password
     } else {
       showSnackbar(success.response.message); // Show error
     }
   }
   ```

## API Integration

### Verify Account API
- **Endpoint**: `POST /VerifyAccountAuth`
- **Request**:
  ```json
  {
    "Username": "user@example.com",
    "appName": "RunnerApp"
  }
  ```
- **Response**:
  ```json
  {
    "isPassed": true/false,
    "message": "Success" or error message,
    "data": { ... }
  }
  ```

### Login API
- **Endpoint**: `POST /auth/register`
- **Request**:
  ```json
  {
    "email": "user@example.com",
    "password": "password123"
  }
  ```

## User Experience

### Happy Path:
1. User enters `user@example.com`
2. Clicks **Continue**
3. ✅ Email verified → Password field appears
4. User enters password
5. Clicks **Login**
6. ✅ Login successful → Navigate to home

### Error Path 1 (Invalid Email):
1. User enters `invalid@email.com`
2. Clicks **Continue**
3. ❌ Error: "Invalid email or account not found"
4. Snackbar shows error message
5. User tries different email

### Error Path 2 (Wrong Password):
1. User enters valid email → verified ✅
2. Password field appears
3. User enters wrong password
4. Clicks **Login**
5. ❌ Error: "Invalid credentials"
6. Snackbar shows error
7. User can retry password or change email

## Features

✅ **Single Button** - Handles both verify and login
✅ **Same Architecture** - No changes to repository/use cases
✅ **Visual Feedback** - Green checkmark when email verified
✅ **Error Handling** - Snackbar for all errors
✅ **Change Email** - User can go back and change email
✅ **Loading State** - Button disabled during API calls
✅ **Validation** - Email and password validation
✅ **Localization** - All text supports i18n

## Button States

| State | Email Verified | Button Text | Action |
|-------|---------------|-------------|---------|
| Initial | ❌ | "Continue" | Verify Email |
| Loading | ❌ | "Loading..." | Disabled |
| Verified | ✅ | "Login" | Login |
| Loading Login | ✅ | "Loading..." | Disabled |

## Translations Added

### English (`assets/lang/en.json`)
```json
{
  "email": "Email",
  "password": "Password",
  "login": "Login",
  "continue": "Continue",
  "forget_password": "Forgot Password?"
}
```

### Arabic (`assets/lang/ar.json`)
```json
{
  "email": "البريد الإلكتروني",
  "password": "كلمة المرور",
  "login": "تسجيل الدخول",
  "continue": "متابعة",
  "forget_password": "نسيت كلمة المرور؟"
}
```

## Testing Checklist

- [ ] Enter valid email → password field appears
- [ ] Enter invalid email → error in snackbar
- [ ] Valid email + correct password → navigate to home
- [ ] Valid email + wrong password → error in snackbar
- [ ] Click "Change Email" → password field disappears
- [ ] No internet → error in snackbar
- [ ] Server error → error in snackbar
- [ ] Button disabled during loading
- [ ] Translations work in both English and Arabic

## Screenshots Flow

```
┌──────────────────────────────┐
│ 1. Initial State             │
│ ┌──────────────────────────┐ │
│ │ Email:                   │ │
│ │ [                     ]  │ │
│ │                          │ │
│ │ [ Continue ]             │ │
│ └──────────────────────────┘ │
└──────────────────────────────┘

┌──────────────────────────────┐
│ 2. After Verify (Success)    │
│ ┌──────────────────────────┐ │
│ │ Email: ✓                 │ │
│ │ [user@email.com       ]  │ │
│ │                          │ │
│ │ Password:                │ │
│ │ [                     ]  │ │
│ │          Forgot Password?│ │
│ │                          │ │
│ │ [ Login ]                │ │
│ │ Change Email             │ │
│ └──────────────────────────┘ │
└──────────────────────────────┘

┌──────────────────────────────┐
│ 3. Error State               │
│ ┌──────────────────────────┐ │
│ │ Email:                   │ │
│ │ [invalid@email.com    ]  │ │
│ │                          │ │
│ │ [ Continue ]             │ │
│ └──────────────────────────┘ │
│ ┌──────────────────────────┐ │
│ │ ⚠ Email not found        │ │
│ └──────────────────────────┘ │
└──────────────────────────────┘
```

## Summary

✅ Two-step login fully implemented
✅ Uses existing architecture (no changes)
✅ Same button for both steps
✅ Password field appears only after email verification
✅ Error messages in snackbar from API response
✅ User-friendly with visual feedback
✅ Supports localization

The implementation is complete and ready to use!
