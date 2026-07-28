import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Planner/data/datasources/planner_local_datasource.dart';
import 'package:runnerapp/Feature/Planner/data/models/request_planner.dart';
import 'package:runnerapp/Feature/Planner/data/models/response_planner.dart';
import 'package:runnerapp/Feature/Planner/domain/ApiServece/api_service_planner.dart';
import 'package:runnerapp/Feature/Planner/domain/repositories/planner_repository.dart';
import 'package:runnerapp/core/Network/api_error_handler.dart';
import 'package:runnerapp/core/Network/api_result.dart';

class PlannerRepositoryImp implements PlannerRepository {
  final ApiServicePlanner _apiServicePlanner;
  final PlannerLocalDataSource _localDataSource;

  PlannerRepositoryImp(this._apiServicePlanner, this._localDataSource);

  @override
  Future<ApiResult<PlannerResponse>> getPlanner(PlannerRequest request) async {
    try {
      debugPrint(
        '📤 Calling getPlanner API: showCompleted=${request.showCompletedForms}, userId=${request.userId}',
      );

      final response = await _apiServicePlanner.getPlanner(
        request.showCompletedForms,
        request.userId,
      );

      debugPrint('✅ Planner API Response: isPassed=${response.isPassed}');
      debugPrint('✅ Planners count: ${response.data.list.length}');

      // Cache the response for offline use
      if (response.isPassed) {
        try {
          await _localDataSource.cachePlannerResponse(response);
          debugPrint('💾 Cached planner response');
        } catch (cacheError) {
          debugPrint('⚠️ Failed to cache planner response: $cacheError');
          // Don't fail the request if caching fails
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint('❌ Error in getPlanner repository:');
      debugPrint('   Error: $error');
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if timeout or offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error or timeout - trying cached data...');

        final cachedResponse = _localDataSource.getCachedPlannerResponse();
        if (cachedResponse != null) {
          final lastUpdate = _localDataSource.getLastUpdateTime();
          debugPrint(
            '✅ Returning cached planner response (Last update: $lastUpdate)',
          );
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
