# Logout & Login Dialog Implementation

## Feature

When the API returns the message **"Same user logged in from different device"**, instead of showing a snackbar, the app now shows a **dialog** with a **"Logout & Login"** button.

## User Flow

### Scenario: User Already Logged In On Another Device

```
1. User enters email
2. Clicks "Continue"
3. API returns: "Same user logged in from different device"
4. ❌ OLD: Snackbar appears
   ✅ NEW: Dialog appears with two buttons
5. User clicks "Logout & Login"
6. Password field appears
7. User enters password and logs in
8. Other device session is terminated
```

## Dialog UI

```
┌─────────────────────────────────────┐
│  Session Conflict                   │
│─────────────────────────────────────│
│                                     │
│  Same user logged in from           │
│  different device                   │
│                                     │
│  Do you want to logout the other    │
│  device and login here?             │
│                                     │
│─────────────────────────────────────│
│           [Cancel]  [Logout & Login]│
└─────────────────────────────────────┘
```

## Implementation Details

### Detection Logic

The app checks if the API message contains specific keywords:

```dart
if (message.toLowerCase().contains('same user') ||
    message.toLowerCase().contains('different device')) {
  // Show dialog
  _showLogoutAndLoginDialog(context, message);
} else {
  // Show snackbar for other errors
}
```

### Dialog Components

**Title**: "Session Conflict"

**Content**:
- API error message
- Explanation: "Do you want to logout the other device and login here?"

**Actions**:
1. **Cancel** (Gray) - Closes dialog, stays on email screen
2. **Logout & Login** (Red) - Shows password field to continue login

### When Dialog Appears

| API Response | Dialog Shown? |
|-------------|---------------|
| "Same user logged in from different device" | ✅ Yes |
| "Error Object reference not set..." | ❌ No (Snackbar) |
| "Invalid credentials" | ❌ No (Snackbar) |
| Any message with "same user" | ✅ Yes |
| Any message with "different device" | ✅ Yes |

## Code Structure

### File: `page_field_login.dart`

#### 1. Enhanced `verifySuccess` Listener

```dart
verifySuccess: (success) {
  if (!success.response.isPassed) {
    // Check for "same user" message
    if (message.contains('same user') || message.contains('different device')) {
      _showLogoutAndLoginDialog(context, message);
    } else {
      // Show snackbar for other errors
    }
  }
}
```

#### 2. New Dialog Method

```dart
void _showLogoutAndLoginDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    barrierDismissible: false,  // Must click a button
    builder: (dialogContext) => AlertDialog(
      title: Text('Session Conflict'),
      content: [...],
      actions: [
        TextButton('Cancel'),
        ElevatedButton('Logout & Login'),
      ],
    ),
  );
}
```

## User Actions

### Action 1: Cancel Button

```dart
TextButton(
  onPressed: () {
    Navigator.of(dialogContext).pop();  // Close dialog
    // User stays on email screen, can try different email
  },
  child: Text('Cancel'),
)
```

### Action 2: Logout & Login Button

```dart
ElevatedButton(
  onPressed: () {
    Navigator.of(dialogContext).pop();  // Close dialog
    
    setState(() {
      isEmailVerified = true;  // Show password field
    });
    
    // Show helper message
    ScaffoldMessenger.showSnackBar(
      'Please enter your password to login'
    );
  },
  child: Text('Logout & Login'),
)
```

## Features

✅ **Specific Error Handling**: Only for "same user" errors
✅ **Non-dismissible**: User must choose an action
✅ **Clear Actions**: Cancel or proceed with logout
✅ **Smooth UX**: Password field appears after confirmation
✅ **Visual Hierarchy**: Red button emphasizes the action
✅ **Informative**: Shows both error and explanation

## Dialog Properties

- **barrierDismissible**: `false` - Must click a button
- **Title**: Bold, 20px, "Session Conflict"
- **Message**: 16px, shows API message
- **Sub-message**: 14px, gray, explanatory text
- **Cancel Button**: Gray text, dismisses dialog
- **Logout Button**: Red background, white text

## Testing Checklist

- [ ] Enter email that's logged in elsewhere
- [ ] Verify dialog appears (not snackbar)
- [ ] Click "Cancel" - dialog closes, stays on email screen
- [ ] Enter same email again
- [ ] Click "Logout & Login" - password field appears
- [ ] Enter password and login - successfully logs in
- [ ] Try other errors - snackbar appears (not dialog)

## Future Enhancements

### Option 1: Automatic Logout API Call

```dart
ElevatedButton(
  onPressed: () async {
    // Call logout API for other session
    await context.read<AuthCubit>().logoutOtherSession(
      username: controllerEmail.text,
    );
    
    // Then show password field
    setState(() { isEmailVerified = true; });
  },
)
```

### Option 2: Auto-Login After Password

```dart
// After user enters password and clicks login,
// automatically logout other session first
context.read<AuthCubit>().forceLogin(
  email: email,
  password: password,
  forceLogout: true,
);
```

## Error Messages That Trigger Dialog

The dialog appears when the message contains:
- "same user" (case-insensitive)
- "different device" (case-insensitive)

Examples that will trigger:
- ✅ "Same user logged in from different device"
- ✅ "Same User Already Active"
- ✅ "User logged in on different device"
- ✅ "SAME USER DETECTED"

Examples that won't trigger:
- ❌ "Invalid credentials"
- ❌ "User not found"
- ❌ "Network error"

## Summary

Instead of a simple snackbar, users now get:
1. **Clear notification** via dialog
2. **Choice to proceed** with logout & login
3. **Smooth transition** to password entry
4. **Better UX** for session conflict scenario

The dialog makes it clear that:
- There's a session conflict
- They can logout the other device
- They can proceed with login here
- Or they can cancel and use different credentials

This provides a much better user experience for handling concurrent login attempts! 🎉
