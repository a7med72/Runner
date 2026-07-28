import 'dart:io';
import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_editCheckList.dart';
import '../../data/models/request_save_form_record.dart';
import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';
import '../repositories/editCheckList_repository.dart';

class EditCheckListUsecase {
  final EditCheckListRepository _repository;
  EditCheckListUsecase(this._repository);

  Future<ApiResult<EditCheckListResponse>> call(
    RequestEditCheckList request,
  ) async {
    return await _repository.getEditCheckList(request);
  }

  Future<ApiResult<VisitTypesApiResponse>> getVisitTypes() async {
    return await _repository.getVisitTypes();
  }

  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecord(
    RequestSaveFormRecord request,
  ) async {
    return await _repository.saveFormRecord(request);
  }

  Future<ApiResult<ResponseSaveFormRecord>> saveFormRecordWithFiles({
    required int formId,
    int? recordId,
    required String recordJson,
    required bool isSubmitted,
    List<File>? generalAttachments,
    List<File>? additionalVisitAttachments,
  }) async {
    return await _repository.saveFormRecordWithFiles(
      formId: formId,
      recordId: recordId,
      recordJson: recordJson,
      isSubmitted: isSubmitted,
      generalAttachments: generalAttachments,
      additionalVisitAttachments: additionalVisitAttachments,
    );
  }
}
