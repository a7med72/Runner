import 'package:runnerapp/Feature/ChecklistRecords/data/models/request_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/domain/repositories/checklist_records_repository.dart';
import 'package:runnerapp/core/Network/api_result.dart';

class ChecklistRecordsUsecase {
  final ChecklistRecordsRepository _repository;
  ChecklistRecordsUsecase(this._repository);

  Future<ApiResult<ChecklistRecordsResponse>> call(
    RequestChecklistRecords request,
  ) =>
      _repository.getChecklistRecords(request);

  Future<ApiResult<ChecklistAccessResponse>> getAccess(
    int formId,
    int userId,
  ) =>
      _repository.getChecklistAccess(formId, userId);
}
