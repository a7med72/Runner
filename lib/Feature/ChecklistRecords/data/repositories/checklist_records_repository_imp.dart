import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/datasources/checklist_records_local_datasource.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/request_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/ApiService/api_service_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/repositories/checklist_records_repository.dart';
import 'package:runnerapp/core/Network/api_error_handler.dart';
import 'package:runnerapp/core/Network/api_result.dart';

class ChecklistRecordsRepositoryImp implements ChecklistRecordsRepository {
  final ApiServiceChecklistRecords _apiService;
  final ChecklistRecordsLocalDataSource _localDataSource;

  ChecklistRecordsRepositoryImp(this._apiService, this._localDataSource);

  @override
  Future<ApiResult<ChecklistRecordsResponse>> getChecklistRecords(
    RequestChecklistRecords request,
  ) async {
    try {
      final response = await _apiService.getChecklistRecords(
        request.fromCreationDate,
        request.toCreationDate,
        request.formId,
        request.recordStatus,
        request.pageIndex,
        request.pageSize,
      );

      debugPrint('✅ ChecklistRecords isPassed=${response.isPassed}');

      if (response.isPassed == true) {
        try {
          await _localDataSource.cacheResponse(response);
        } catch (e) {
          debugPrint('⚠️ Failed to cache checklist records: $e');
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint('===ErrorChecklistRecords===$error');

      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        final cached = _localDataSource.getCachedResponse();
        if (cached != null) return ApiResult.success(cached);
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<ChecklistAccessResponse>> getChecklistAccess(
    int formId,
    int userId,
  ) async {
    try {
      final response = await _apiService.getChecklistAccess(formId, userId);
      debugPrint('✅ ChecklistAccess isPassed=${response.isPassed}');
      return ApiResult.success(response);
    } catch (error) {
      debugPrint('===ErrorChecklistAccess===$error');
      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
