import 'package:runnerapp/core/DI/injection.dart';
import 'package:runnerapp/core/Network/token_validator.dart';
import 'package:runnerapp/core/Routing/routres.dart';

/// Helper to determine initial route based on authentication status
class InitialRouteHelper {
  /// Get initial route based on token validity
  static Future<String> getInitialRoute() async {
    final tokenValidator = getIt<TokenValidator>();

    final isAuthenticated = await tokenValidator.isAuthenticated();

    if (isAuthenticated) {
      return Routre.navigationBar;
    } else {
      return Routre.login;
    }
  }
}
