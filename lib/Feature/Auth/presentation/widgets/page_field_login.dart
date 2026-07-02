import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';
import 'package:runnerapp/core/Routing/routres.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

import '../../../../core/Localization/extension_locale.dart';
import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/app_validator.dart';
import '../../../../core/Widget/button_customer.dart';
import '../../../../core/Widget/text_field_customer.dart';

class PageFieldLogin extends StatefulWidget {
  const PageFieldLogin({super.key});

  @override
  State<PageFieldLogin> createState() => _PageFieldLoginState();
}

class _PageFieldLoginState extends State<PageFieldLogin> {
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Track if email is verified
  bool isEmailVerified = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    super.dispose();
  }

  void _handleSubmit(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      if (!isEmailVerified) {
        // Step 1: Verify email
        context.read<AuthCubit>().verifyAccount(
          username: controllerEmail.text.trim(),
          appName: 'beytiapp/login',
        );
      } else {
        // Step 2: Login with email and password
        context.read<AuthCubit>().login(
          email: controllerEmail.text.trim(),
          password: controllerPassword.text,
          appName: "PWA",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {
            print('🔄 Loading...');
          },
          verifySuccess: (success) {
            print(
              '✅ VerifySuccess in UI: isPassed=${success.response.isPassed}, message="${success.response.message}"',
            );
            // Check if verification passed
            if (success.response.isPassed) {
              // Show password field
              setState(() {
                isEmailVerified = true;
              });
              print('✅ Email verified - showing password field');
            } else {
              // Check if message is about same user logged in
              if (success.response.message.toLowerCase().contains(
                    'same user',
                  ) ||
                  success.response.message.toLowerCase().contains(
                    'different device',
                  )) {
                // Show dialog with logout & login option
                _showLogoutAndLoginDialog(context, success.response.message);
              } else {
                // Show error message in snackbar for other errors
                print(
                  '❌ Verification failed - showing snackbar: "${success.response.message}"',
                );

                ScaffoldMessenger.of(context).clearSnackBars();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success.response.message,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    backgroundColor: Colors.red.shade700,
                    duration: Duration(seconds: 5),
                    behavior: SnackBarBehavior.floating,
                    margin: EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    action: SnackBarAction(
                      label: 'OK',
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                );
              }
            }
          },
          loginSuccess: (success) {
            print(
              '✅ LoginSuccess in UI: isPassed=${success.response.isPassed}, message="${success.response.message}"',
            );

            // Check if login passed
            if (success.response.isPassed) {
              // Navigate to home after successful login
              print('✅ Login successful! Navigating to home...');
              Navigator.pushReplacementNamed(context, Routre.navigationBar);
            } else {
              // Check if message is about same user logged in
              if (success.response.message.toLowerCase().contains(
                    'same user',
                  ) ||
                  success.response.message.toLowerCase().contains(
                    'different device',
                  )) {
                // Show dialog with logout & login option
                _showLogoutAndLoginDialog(context, success.response.message);
              } else {
                // Show error message in snackbar for other errors
                print(
                  '❌ Login failed - showing snackbar: "${success.response.message}"',
                );

                ScaffoldMessenger.of(context).clearSnackBars();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success.response.message,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    backgroundColor: Colors.red.shade700,
                    duration: Duration(seconds: 5),
                    behavior: SnackBarBehavior.floating,
                    margin: EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    action: SnackBarAction(
                      label: 'OK',
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                );
              }
            }
          },
          logoutSuccess: (_) {},
          error: (error) {
            // Show error message in snackbar
            print('❌ Error state: "${error.message}"');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 4),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeMap(
          loading: (_) => true,
          orElse: () => false,
        );

        return Form(
          key: _formKey,
          child: Column(
            children: [
              // Email field (always visible)
              TextFieldCustomer(
                controller: controllerEmail,
                validator: AppValidator.emailUsernameOrNumber,
                hintText: context.tr("email"),
                labelText: context.tr("email"),
                suffixIcon: isEmailVerified
                    ? Icon(Icons.check_circle, color: Colors.green)
                    : null,
              ),
              15.vh,

              // Show password field only after email verification
              if (isEmailVerified) ...[
                TextFieldCustomer(
                  controller: controllerPassword,
                  obscureText: true,
                  validator: AppValidator.password,
                  hintText: context.tr("password"),
                ),
                2.vh,
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {
                      // Handle forgot password
                    },
                    child: Text(
                      context.tr("forget_password"),
                      style: TextStyles.bodyRegularLarg.copyWith(
                        color: context.colors.surface,
                      ),
                    ),
                  ),
                ),
              ],

              30.vh,
              // Spacer(),

              // Submit button (handles both verify and login)
              ButtonCustomer(
                onPressed: isLoading ? null : () => _handleSubmit(context),
                text: isLoading
                    ? 'Loading...'
                    : isEmailVerified
                    ? context.tr('login')
                    : context.tr('continue'),
              ),

              // Show back button if email is verified
              if (isEmailVerified) ...[
                10.vh,
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          setState(() {
                            isEmailVerified = false;
                            controllerPassword.clear();
                          });
                        },
                  child: Text('Change Email'),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  // Show dialog for "Same user logged in from different device"
  void _showLogoutAndLoginDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          'Session Conflict',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message, style: TextStyle(fontSize: 16)),
            16.vh,
            Text(
              'Do you want to logout the other device and login here?',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              // Optionally clear the email field or reset state
            },
            child: Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();

              // Call logout for the other session and then login
              // Assuming the password field is already shown
              setState(() {
                isEmailVerified = true;
              });

              // If you need to automatically login after logout, you can:
              // 1. First call a logout API for the other session
              // 2. Then call login
              // For now, just show the password field

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Please enter your password to login'),
                  backgroundColor: Colors.blue,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text('Logout & Login'),
          ),
        ],
      ),
    );
  }
}
