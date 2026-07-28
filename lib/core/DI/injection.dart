import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:runnerapp/core/Network/api_service.dart';
import 'package:runnerapp/core/Network/auth_dio_client.dart';
import 'package:runnerapp/core/Network/dio_client.dart';
import 'package:runnerapp/core/Network/token_validator.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/Feature/Auth/data/repositories/auth_repository_impl.dart';
import 'package:runnerapp/Feature/Auth/domain/repositories/auth_repository.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/login_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/logout_usecase.dart';
import 'package:runnerapp/Feature/Auth/domain/usecases/verify_account_usecase.dart';
import 'package:runnerapp/Feature/Auth/presentation/cubit/auth_cubit.dart';
import 'package:runnerapp/Feature/Home/data/datasources/category_local_datasource.dart';
import 'package:runnerapp/Feature/Home/data/repositories/category_repository_imp.dart';
import 'package:runnerapp/Feature/Home/domain/ApiServece/api_service_category.dart';
import 'package:runnerapp/Feature/Home/domain/repositories/category_repository.dart';
import 'package:runnerapp/Feature/Home/domain/usecases/category_usecase.dart';
import 'package:runnerapp/Feature/Home/presentation/cubit/category_cubit.dart';
import 'package:runnerapp/Feature/Planner/data/datasources/planner_local_datasource.dart';
import 'package:runnerapp/Feature/Planner/data/repositories/planner_repository_imp.dart';
import 'package:runnerapp/Feature/Planner/domain/ApiServece/api_service_planner.dart';
import 'package:runnerapp/Feature/Planner/domain/repositories/planner_repository.dart';
import 'package:runnerapp/Feature/Planner/domain/usecases/planner_usecase.dart';
import 'package:runnerapp/Feature/Planner/presentation/cubit/planner_cubit.dart';
import 'package:runnerapp/Feature/Notification/data/datasources/notification_local_datasource.dart';
import 'package:runnerapp/Feature/Notification/data/repositories/notification_repository_imp.dart';
import 'package:runnerapp/Feature/Notification/domain/ApiServece/notification_api_service.dart';
import 'package:runnerapp/Feature/Notification/domain/repositories/notification_repository.dart';
import 'package:runnerapp/Feature/Notification/domain/usecases/notification_usecase.dart';
import 'package:runnerapp/Feature/Notification/presentation/cubit/notification_cubit.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/datasources/checklist_records_local_datasource.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/repositories/checklist_records_repository_imp.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/ApiService/api_service_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/repositories/checklist_records_repository.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/usecases/checklist_records_usecase.dart';
import 'package:runnerapp/Feature/ChecklistRecords/presentation/cubit/checklist_records_cubit.dart';
import 'package:runnerapp/Feature/Collection/data/datasources/category_local_datasource.dart';
import 'package:runnerapp/Feature/Collection/data/repositories/collection_repository_imp.dart';
import 'package:runnerapp/Feature/Collection/domain/ApiServece/api_service_collection.dart';
import 'package:runnerapp/Feature/Collection/domain/repositories/collection_repository.dart';
import 'package:runnerapp/Feature/Collection/domain/usecases/collection_usecase.dart';
import 'package:runnerapp/Feature/Collection/presentation/cubit/collection_cubit.dart';
import 'package:runnerapp/Feature/EditCheckList/data/datasources/editCheckList_local_datasource.dart';
import 'package:runnerapp/Feature/EditCheckList/data/repositories/category_repository_imp.dart';
import 'package:runnerapp/Feature/EditCheckList/domain/ApiServece/service_api_EditCheckList.dart';
import 'package:runnerapp/Feature/EditCheckList/domain/repositories/editCheckList_repository.dart';
import 'package:runnerapp/Feature/EditCheckList/domain/usecases/editCheckList_usecase.dart';
import 'package:runnerapp/Feature/EditCheckList/presentation/cubit/editCheckList_cubit.dart';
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
  // ========== Initialize Hive ==========
  await Hive.initFlutter();

  // ========== Local Data Sources ==========
  final authLocalDataSource = AuthLocalDataSource();
  await authLocalDataSource.init();
  getIt.registerSingleton<AuthLocalDataSource>(authLocalDataSource);

  final categoryLocalDataSource = CategoryLocalDataSource();
  await categoryLocalDataSource.init();
  getIt.registerSingleton<CategoryLocalDataSource>(categoryLocalDataSource);

  final plannerLocalDataSource = PlannerLocalDataSource();
  await plannerLocalDataSource.init();
  getIt.registerSingleton<PlannerLocalDataSource>(plannerLocalDataSource);

  final collectionLocalDataSource = CollectionLocalDataSource();
  await collectionLocalDataSource.init();
  getIt.registerSingleton<CollectionLocalDataSource>(collectionLocalDataSource);

  final checklistRecordsLocalDataSource = ChecklistRecordsLocalDataSource();
  await checklistRecordsLocalDataSource.init();
  getIt.registerSingleton<ChecklistRecordsLocalDataSource>(
    checklistRecordsLocalDataSource,
  );

  final notificationLocalDataSource = NotificationLocalDataSource();
  await notificationLocalDataSource.init();
  getIt.registerSingleton<NotificationLocalDataSource>(
    notificationLocalDataSource,
  );

  final editCheckListLocalDataSource = EditCheckListLocalDataSource();
  await editCheckListLocalDataSource.init();
  getIt.registerSingleton<EditCheckListLocalDataSource>(
    editCheckListLocalDataSource,
  );

  // Token Validator
  getIt.registerLazySingleton<TokenValidator>(
    () => TokenValidator(getIt<AuthLocalDataSource>()),
  );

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

  // Category API Service (uses DioClient with auth interceptor)
  getIt.registerLazySingleton<ApiServiceCategory>(
    () => ApiServiceCategory(getIt<DioClient>().dio),
  );

  // Planner API Service (uses DioClient with auth interceptor)
  getIt.registerLazySingleton<ApiServicePlanner>(
    () => ApiServicePlanner(getIt<DioClient>().dio),
  );

  // Collection API Service
  getIt.registerLazySingleton<ApiServiceCollection>(
    () => ApiServiceCollection(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<ApiServiceChecklistRecords>(
    () => ApiServiceChecklistRecords(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<ApiServiceEditCheckList>(
    () => ApiServiceEditCheckList(getIt<DioClient>().dio),
  );

  // Notification API Service (uses DioClient with auth interceptor)
  getIt.registerLazySingleton<NotificationApiService>(
    () => NotificationApiService(getIt<DioClient>().dio),
  );

  // ========== Data Sources ==========
  // Data sources can be added here if needed for additional data sources
  // For now, we're using ApiService directly in repositories

  // ========== Repositories ==========
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<ApiService>(instanceName: 'authApi'),
      getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImp(
      getIt<ApiServiceCategory>(),
      getIt<CategoryLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<CollectionRepository>(
    () => CollectionRepositoryImp(
      getIt<ApiServiceCollection>(),
      getIt<CollectionLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<ChecklistRecordsRepository>(
    () => ChecklistRecordsRepositoryImp(
      getIt<ApiServiceChecklistRecords>(),
      getIt<ChecklistRecordsLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<PlannerRepository>(
    () => PlannerRepositoryImp(
      getIt<ApiServicePlanner>(),
      getIt<PlannerLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImp(
      getIt<NotificationApiService>(),
      getIt<NotificationLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<EditCheckListRepository>(
    () => EditCheckListRepositoryImp(
      getIt<ApiServiceEditCheckList>(),
      getIt<EditCheckListLocalDataSource>(),
    ),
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

  getIt.registerLazySingleton<CategoryUsecase>(
    () => CategoryUsecase(getIt<CategoryRepository>()),
  );

  getIt.registerLazySingleton<CollectionUsecase>(
    () => CollectionUsecase(getIt<CollectionRepository>()),
  );

  getIt.registerLazySingleton<ChecklistRecordsUsecase>(
    () => ChecklistRecordsUsecase(getIt<ChecklistRecordsRepository>()),
  );

  getIt.registerLazySingleton<PlannerUsecase>(
    () => PlannerUsecase(getIt<PlannerRepository>()),
  );

  getIt.registerLazySingleton<NotificationUsecase>(
    () => NotificationUsecase(getIt<NotificationRepository>()),
  );

  getIt.registerLazySingleton<EditCheckListUsecase>(
    () => EditCheckListUsecase(getIt<EditCheckListRepository>()),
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

  getIt.registerFactory<CategoryCubit>(
    () => CategoryCubit(getIt<CategoryUsecase>()),
  );

  getIt.registerFactory<ChecklistRecordsCubit>(
    () => ChecklistRecordsCubit(
      getIt<ChecklistRecordsUsecase>(),
      getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerFactory<CollectionCubit>(
    () => CollectionCubit(
      getIt<CollectionUsecase>(),
      getIt<CategoryLocalDataSource>(),
      getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerFactory<PlannerCubit>(
    () => PlannerCubit(getIt<PlannerUsecase>(), getIt<AuthLocalDataSource>()),
  );

  getIt.registerFactory<NotificationCubit>(
    () => NotificationCubit(
      getIt<NotificationUsecase>(),
      getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerFactory<NavigationCubit>(() => NavigationCubit());

  getIt.registerFactory<EditCheckListCubit>(
    () => EditCheckListCubit(getIt<EditCheckListUsecase>()),
  );
}

/// Clear all registered dependencies (useful for testing)
void resetDependencies() {
  getIt.reset();
}
