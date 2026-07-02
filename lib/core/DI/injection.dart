import 'package:get_it/get_it.dart';
import 'package:runnerapp/core/Network/api_service.dart';
import 'package:runnerapp/core/Network/auth_dio_client.dart';
import 'package:runnerapp/core/Network/dio_client.dart';
import 'package:runnerapp/Feature/Auth/data/repositories/auth_repository_impl.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/login_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/logout_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/verify_account_usecase.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';
import 'package:runnerapp/core/Widget/Navigation_Bar/navigation_cubit.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Initialize all dependencies
///
/// Call this in main() before runApp()
///
/// Dependency types:
/// - Singleton: Created once, same instance always returned
/// - LazySingleton: Created once when first requested
/// - Factory: New instance created every time
Future<void> initializeDependencies() async {
  // ========== Network Layer ==========

  // Dio clients (Singletons - reuse same instance)
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<AuthDioClient>(() => AuthDioClient());

  // API Services
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<DioClient>().dio),
  );

  // Separate API service for auth endpoints (uses AuthDioClient)
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<AuthDioClient>().dio),
    instanceName: 'authApi', // Named instance for auth endpoints
  );

  // ========== Data Sources ==========
  // Data sources can be added here if needed for additional data sources
  // For now, we're using ApiService directly in repositories

  // ========== Repositories ==========
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<ApiService>(instanceName: 'authApi')),
  );

  // ========== Use Cases ==========
  getIt.registerLazySingleton<VerifyAccountUseCase>(
    () => VerifyAccountUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );

  // ========== Cubits / BLoCs ==========
  // Register as factories (new instance each time)
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(
      getIt<VerifyAccountUseCase>(),
      getIt<LoginUseCase>(),
      getIt<LogoutUseCase>(),
    ),
  );

  getIt.registerFactory<NavigationCubit>(() => NavigationCubit());
}

/// Clear all registered dependencies (useful for testing)
void resetDependencies() {
  getIt.reset();
}
