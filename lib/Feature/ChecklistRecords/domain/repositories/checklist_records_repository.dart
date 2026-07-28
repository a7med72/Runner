import 'package:runnerapp/Feature/ChecklistRecords/data/models/request_checklist_records.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/core/Network/api_result.dart';

abstract class ChecklistRecordsRepository {
  Future<ApiResult<ChecklistRecordsResponse>> getChecklistRecords(
    RequestChecklistRecords request,
  );

  Future<ApiResult<ChecklistAccessResponse>> getChecklistAccess(
    int formId,
    int userId,
  );
}
