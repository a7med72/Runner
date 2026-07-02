import 'package:flutter/widgets.dart';
import 'package:runnerapp/core/Localization/app_localization.dart';

extension ExtensionLocale on BuildContext {
  /// Simple translation helper. Returns the provided key or empty string if none.
  String tr(String key) {
    return AppLocalization.translate(key);
  }
}
