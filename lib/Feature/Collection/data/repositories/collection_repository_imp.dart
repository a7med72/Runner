import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Collection/data/models/request_collection.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';
import 'package:runnerapp/Feature/Collection/domain/ApiServece/api_service_collection.dart';
import 'package:runnerapp/core/Network/api_result.dart';
import '../../../../core/Network/api_error_handler.dart';
import 'package:runnerapp/Feature/Collection/domain/repositories/collection_repository.dart';
import 'package:runnerapp/Feature/Collection/data/datasources/category_local_datasource.dart';

class CollectionRepositoryImp implements CollectionRepository {
  final ApiServiceCollection _apiServiceCollection;
  final CollectionLocalDataSource _localDataSource;

  CollectionRepositoryImp(this._apiServiceCollection, this._localDataSource);

  @override
  Future<ApiResult<FormsResponse>> getCollection(
    RequestCollection request,
  ) async {
    try {
      debugPrint(
        '📤 Calling getCategory API: pageIndex=${request.pageIndex}, pageSize=${request.pageSize}',
      );

      final response = await _apiServiceCollection.getCollection(
        request.categoryId,
        request.userId,
        null,
        request.pageIndex,
        request.pageSize,
      );

      debugPrint('✅ Collection API Response: isPassed=${response.isPassed}');
      debugPrint('✅ Collection count: ${response.data?.list.length}');

      // Cache the response for offline use
      if (response.isPassed == true) {
        try {
          await _localDataSource.cacheCollectionResponse(response);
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

        final cachedResponse = _localDataSource.getCachedCollectionResponse();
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
