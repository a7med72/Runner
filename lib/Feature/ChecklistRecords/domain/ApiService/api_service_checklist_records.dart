import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:runnerapp/Feature/ChecklistRecords/data/models/response_checklist_records.dart';
import 'package:runnerapp/core/Network/api_constants.dart';

part 'api_service_checklist_records.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiServiceChecklistRecords {
  factory ApiServiceChecklistRecords(Dio dio, {String baseUrl}) =
      _ApiServiceChecklistRecords;

  @GET(ApiConstants.checklistRecords)
  Future<ChecklistRecordsResponse> getChecklistRecords(
    @Query('FromCreationDate') String? fromCreationDate,
    @Query('ToCreationDate') String? toCreationDate,
    @Query('FormId') int formId,
    @Query('Record_Status') int recordStatus,
    @Query('pageIndex') int pageIndex,
    @Query('pageSize') int pageSize,
  );

  @GET(ApiConstants.checklistAccess)
  Future<ChecklistAccessResponse> getChecklistAccess(
    @Query('formId') int formId,
    @Query('userId') int userId,
  );
}
