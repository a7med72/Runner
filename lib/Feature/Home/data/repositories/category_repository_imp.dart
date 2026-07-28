import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Home/data/datasources/category_local_datasource.dart';
import 'package:runnerapp/Feature/Home/data/models/request_category.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';
import 'package:runnerapp/Feature/Home/domain/ApiServece/api_service_category.dart';
import 'package:runnerapp/Feature/Home/domain/repositories/category_repository.dart';
import 'package:runnerapp/core/Network/api_result.dart';

import '../../../../core/Network/api_error_handler.dart';

class CategoryRepositoryImp implements CategoryRepository {
  final ApiServiceCategory _apiServiceCategory;
  final CategoryLocalDataSource _localDataSource;

  CategoryRepositoryImp(this._apiServiceCategory, this._localDataSource);

  @override
  Future<ApiResult<CategoryResponse>> getCategory(
    RequestCategory request,
  ) async {
    try {
      debugPrint(
        '📤 Calling getCategory API: pageIndex=${request.pageIndex}, pageSize=${request.pageSize}',
      );

      final response = await _apiServiceCategory.getCategory(
        request.pageIndex,
        request.pageSize,
      );

      debugPrint('✅ Category API Response: isPassed=${response.isPassed}');
      // debugPrint('✅ Categories count: ${response.data.list.length}');

      // Cache the response for offline use
      if (response.isPassed) {
        try {
          await _localDataSource.cacheCategoryResponse(response);
          debugPrint('💾 Cached category response');
        } catch (cacheError) {
          debugPrint('⚠️ Failed to cache category response: $cacheError');
          // Don't fail the request if caching fails
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint("===ErrorCategory===$error");
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error - trying cached data...');

        final cachedResponse = _localDataSource.getCachedCategoryResponse();
        if (cachedResponse != null) {
          final lastUpdate = _localDataSource.getLastUpdateTime();
          debugPrint(
            '✅ Returning cached category response (Last update: $lastUpdate)',
          );
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
