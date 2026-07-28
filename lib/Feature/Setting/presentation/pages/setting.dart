import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:runnerapp/core/Widget/text_field_customer.dart';

import '../../../../core/Localization/local_cubit.dart';
import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Thems/theme_cubit.dart';
import '../../../../core/Widget/app_bar_home.dart';
import '../../../../core/Widget/app_validator.dart';
import '../../../../core/Widget/card_customer.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  final AuthLocalDataSource _authLocalDataSource = getIt<AuthLocalDataSource>();

  String _username = '';
  String _email = '';
  int? _userId;
  bool obscureText = false;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  void _loadUserInfo() {
    setState(() {
      _username = _authLocalDataSource.getUsername() ?? 'N/A';
      _email = _authLocalDataSource.getUserEmail() ?? 'N/A';
      _userId = _authLocalDataSource.getUserId();
    });
  }

  void _showChangePasswordBottomSheet(BuildContext context) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 24,
          right: 24,
          top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('change_password'),
              style: TextStyles.headingBoldLarg.copyWith(
                color: context.extraColors.text,
              ),
            ),
            24.vh,

            // Old Password
            TextFieldCustomer(
              validator: AppValidator.password,
              controller: oldPasswordController,
              obscureText: obscureText,
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
                child: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                ),
              ),
              labelText: context.tr('old_password'),
              hintText: context.tr('old_password'),
            ),

            16.vh,
            // New Password
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: context.tr('new_password'),
                prefixIcon: const Icon(Icons.lock),
                border: const OutlineInputBorder(),
              ),
            ),
            16.vh,
            // Confirm Password
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: context.tr('confirm_password'),
                prefixIcon: const Icon(Icons.lock),
                border: const OutlineInputBorder(),
              ),
            ),
            24.vh,
            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement change password logic
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(context.tr('save')),
              ),
            ),
            16.vh,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarHome(tittle: context.tr('settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Card
            CardCustomer(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Icon
                    Center(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: context.colors.primary,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: context.colors.surface,
                        ),
                      ),
                    ),
                    24.vh,
                    // Username
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline,
                          color: context.colors.secondary,
                        ),
                        12.vw,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('Username'),
                                style: TextStyles.bodyRegularSmall.copyWith(
                                  color: context.colors.secondary,
                                ),
                              ),
                              4.vh,
                              Text(
                                _username,
                                style: TextStyles.bodyRegularLarg.copyWith(
                                  color: context.extraColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    16.vh,
                    // Email
                    Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: context.colors.secondary,
                        ),
                        12.vw,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('email'),
                                style: TextStyles.bodyRegularSmall.copyWith(
                                  color: context.colors.secondary,
                                ),
                              ),
                              4.vh,
                              Text(
                                _email,
                                style: TextStyles.bodyRegularLarg.copyWith(
                                  color: context.extraColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            10.vh,
            // Language Card
            CardCustomer(
              child: InkWell(
                onTap: () {
                  context.read<LocaleCubit>().toggleLocale();
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.language,
                        color: context.colors.primary,
                        size: 28,
                      ),
                      16.vw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr("english"),
                              style: TextStyles.bodyRegularLarg.copyWith(
                                color: context.extraColors.text,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: context.colors.secondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            10.vh,
            CardCustomer(
              child: InkWell(
                onTap: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.mode_night_rounded,
                        color: context.colors.primary,
                        size: 28,
                      ),
                      16.vw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr("dark"),
                              style: TextStyles.bodyRegularLarg.copyWith(
                                color: context.extraColors.text,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: context.colors.secondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            16.vh,
            // Change Password Card
            CardCustomer(
              child: InkWell(
                onTap: () => _showChangePasswordBottomSheet(context),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lock_outline,
                        color: context.colors.primary,
                        size: 28,
                      ),
                      16.vw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Change Password',
                              style: TextStyles.bodyRegularLarg.copyWith(
                                color: context.extraColors.text,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            4.vh,
                            Text(
                              'Update your password',
                              style: TextStyles.bodyRegularSmall.copyWith(
                                color: context.colors.secondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: context.colors.secondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            24.vh,
            // Logout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement logout
                  // Call logout usecase and navigate to login
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
