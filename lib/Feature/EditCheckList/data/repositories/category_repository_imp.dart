import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:runnerapp/core/Network/api_result.dart';

import '../../../../core/Network/api_error_handler.dart';
import '../../domain/ApiServece/service_api_EditCheckList.dart';
import '../../domain/repositories/editCheckList_repository.dart';
import '../datasources/editCheckList_local_datasource.dart';
import '../models/request_editCheckList.dart';
import '../models/request_save_form_record.dart';
import '../models/response_editCheckList.dart';
import '../models/visit_types_response.dart';

class EditCheckListRepositoryImp implements EditCheckListRepository {
  final ApiServiceEditCheckList _apiServiceCategory;
  final EditCheckListLocalDataSource _localDataSource;

  EditCheckListRepositoryImp(this._apiServiceCategory, this._localDataSource);

  @override
  Future<ApiResult<EditCheckListResponse>> getEditCheckList(
    RequestEditCheckList request,
  ) async {
    try {
      debugPrint(
        '📤 Calling getEditCheckList API: pageIndex=${request.formId}, pageSize=${request.recordId}',
      );

      final apiResponse = await _apiServiceCategory.getEditCheckList(
        request.formId,
        request.recordId,
      );

      final response = apiResponse.data;
      if (response == null) {
        return ApiResult.failure(
          ErrorHandler.fromException(Exception('No data returned')),
        );
      }

      debugPrint('✅ EditCheckList API Response: formId=${response.formId}');
      // debugPrint('✅ Categories count: ${response.data.list.length}');

      // Cache the response for offline use
      {
        try {
          await _localDataSource.cacheEditCheckListResponse(response);
          debugPrint('💾 Cached EditCheckList response');
        } catch (cacheError) {
          debugPrint('⚠️ Failed to cache EditCheckList response: $cacheError');
          // Don't fail the request if caching fails
        }
      }

      return ApiResult.success(response);
    } catch (error) {
      debugPrint("===ErrorEditCheckList===$error");
      debugPrint('   Type: ${error.runtimeType}');

      // Try to get cached data if offline
      if (error is DioException &&
          (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.connectionError)) {
        debugPrint('🔌 Network error - trying cached data...');

        final cachedResponse = _localDataSource
            .getCachedEditCheckListResponse();
        if (cachedResponse != null) {
          final lastUpdate = _localDataSource.getLastUpdateTime();
          debugPrint(
            '✅ Returning cached EditCheckList response (Last update: $lastUpdate)',
          );
          return ApiResult.success(cachedResponse);
        }
      }

      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<VisitTypesApiResponse>> getVisitTypes() async {
    try {
      final response = await _apiServiceCategory.getVisitTypes();
      return ApiResult.success(response);
    } catch (error) {
      debugPrint("===ErrorGetVisitTypes===$error");
      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecord(
    RequestSaveFormRecord request,
  ) async {
    try {
      debugPrint(
        '📤 Calling SaveFormRecord API: formId=${request.formId}, recordId=${request.recordId}, isSubmitted=${request.isSubmitted}',
      );

      final response = await _apiServiceCategory.saveFormRecord(request);

      debugPrint(
        '✅ SaveFormRecord API Response: isPassed=${response.isPassed}, message=${response.message}, recordId=${response.data?.recordId}',
      );

      if (response.isPassed == true) {
        return ApiResult.success(response);
      } else {
        return ApiResult.failure(
          ErrorHandler.fromException(
            Exception(response.message ?? 'Save failed'),
          ),
        );
      }
    } catch (error) {
      debugPrint("===ErrorSaveFormRecord===$error");
      debugPrint('   Type: ${error.runtimeType}');
      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }

  @override
  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecordWithFiles({
    required int formId,
    int? recordId,
    required String recordJson,
    required bool isSubmitted,
    List<File>? generalAttachments,
    List<File>? additionalVisitAttachments,
  }) async {
    try {
      debugPrint(
        '📤 Calling SaveFormRecordWithFiles API: formId=$formId, recordId=$recordId, isSubmitted=$isSubmitted',
      );
      debugPrint(
        '   📎 General attachments: ${generalAttachments?.length ?? 0}',
      );
      debugPrint(
        '   📎 Additional visit attachments: ${additionalVisitAttachments?.length ?? 0}',
      );

      // Convert File objects to MultipartFile
      List<MultipartFile>? generalMultipartFiles;
      if (generalAttachments != null && generalAttachments.isNotEmpty) {
        generalMultipartFiles = [];
        for (var file in generalAttachments) {
          final multipartFile = await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          );
          generalMultipartFiles.add(multipartFile);
        }
        debugPrint(
          '   ✅ Converted ${generalMultipartFiles.length} general files to multipart',
        );
      }

      List<MultipartFile>? additionalMultipartFiles;
      if (additionalVisitAttachments != null &&
          additionalVisitAttachments.isNotEmpty) {
        additionalMultipartFiles = [];
        for (var file in additionalVisitAttachments) {
          final multipartFile = await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          );
          additionalMultipartFiles.add(multipartFile);
        }
        debugPrint(
          '   ✅ Converted ${additionalMultipartFiles.length} additional files to multipart',
        );
      }

      final response = await _apiServiceCategory.saveFormRecordWithFiles(
        formId,
        recordId,
        recordJson,
        isSubmitted,
        generalMultipartFiles,
        additionalMultipartFiles,
      );

      debugPrint(
        '✅ SaveFormRecordWithFiles API Response: isPassed=${response.isPassed}, message=${response.message}',
      );

      if (response.isPassed == true) {
        return ApiResult.success(response);
      } else {
        return ApiResult.failure(
          ErrorHandler.fromException(
            Exception(response.message ?? 'Save failed'),
          ),
        );
      }
    } catch (error) {
      debugPrint("===ErrorSaveFormRecordWithFiles===$error");
      debugPrint('   Type: ${error.runtimeType}');
      return ApiResult.failure(ErrorHandler.fromException(error));
    }
  }
}
