import 'dart:io';
import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_editCheckList.dart';
import '../../data/models/request_save_form_record.dart';
import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';

abstract class EditCheckListRepository {
  Future<ApiResult<EditCheckListResponse>> getEditCheckList(
    RequestEditCheckList request,
  );

  Future<ApiResult<VisitTypesApiResponse>> getVisitTypes();

  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecord(
    RequestSaveFormRecord request,
  );

  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecordWithFiles({
    required int formId,
    int? recordId,
    required String recordJson,
    required bool isSubmitted,
    List<File>? generalAttachments,
    List<File>? additionalVisitAttachments,
  });
}
