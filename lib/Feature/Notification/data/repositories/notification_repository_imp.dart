import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/Notification/data/models/request_notification.dart';
import 'package:runnerapp/Feature/Notification/data/models/request_notification_query.dart';
import 'package:runnerapp/Feature/Notification/data/models/response_notification.dart';
import 'package:runnerapp/Feature/Notification/domain/ApiServece/notification_api_service.dart';
import 'package:runnerapp/Feature/Notification/domain/repositories/notification_repository.dart';
import 'package:runnerapp/core/Network/api_error_handler.dart';
import 'package:runnerapp/core/Network/api_result.dart';

import '../datasources/notification_local_datasource.dart';

class NotificationRepositoryImp implements NotificationRepository {
  final NotificationApiService _notificationApiService;
  final NotificationLocalDataSource _localDataSource;

  NotificationRepositoryImp(
    this._notificationApiService,
    this._localDataSource,
  );

  @override
  Future<ApiResult<NotificationResponse>> getNotification(
    RequestNotificationQuery requestQuery,
    RequestNotification requestBody,
  ) async {
    try {
      debugPrint(
        '📤 Calling getNotification API: pageIndex=${requestQuery.pageIndex}, pageSize=${requestQuery.pageSize}, userId=${requestBody.userId}, isRead=${requestBody.isRead}',
      );

      final response = await _notificationApiService.getNotification(
        requestQuery.pageIndex,
        requestQuery.pageSize,
        requestBody.toJson(),
      );

      debugPrint('✅ Notification API Response: isPassed=${response.isPassed}');
      debugPrint('✅ Notifications count: ${response.data.list.length}');
      debugPrint('✅ Page: ${response.data.page}/${response.data.pages}');

      // Cache the response for offline use
      if (response.isPassed) {
        try {
          await _localDataSource.cachenotificationResponse(response);
          debugPrint('💾 Cached notification response');
        } catch (cacheError) {
          debugPrint('⚠️ Failed to cache notification response: $cacheError');
          // Don't fail the request if caching fails
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint('❌ Error in getNotification repository:');
      debugPrint('   Error: $error');
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error - trying cached data...');

        final cachedResponse = _localDataSource.getCachednotificationResponse();
        if (cachedResponse != null) {
          final lastUpdate = _localDataSource.getLastUpdateTime();
          debugPrint(
            '✅ Returning cached notification response (Last update: $lastUpdate)',
          );
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
