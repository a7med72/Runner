import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/Network/api_constants.dart';
import '../../data/models/request_save_form_record.dart';
import '../../data/models/response_editCheckList.dart';
import '../../data/models/visit_types_response.dart';

part 'service_api_EditCheckList.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiServiceEditCheckList {
  factory ApiServiceEditCheckList(Dio dio, {String baseUrl}) =
      _ApiServiceEditCheckList;

  @GET(ApiConstants.editCheckList)
  Future<EditCheckListApiResponse> getEditCheckList(
    @Query('Form_Id') int formId,
    @Query('Record_Id') int recordId,
  );

  @GET(ApiConstants.visitTypesGetList)
  Future<VisitTypesApiResponse> getVisitTypes();

  @POST(ApiConstants.saveFormRecord)
  Future<ResponseSaveFormRecord> saveFormRecord(
    @Body() RequestSaveFormRecord request,
  );

  /// Upload form record with file attachments (multipart)
  @POST(ApiConstants.saveFormRecord)
  @MultiPart()
  Future<ResponseSaveFormRecord> saveFormRecordWithFiles(
    @Part(name: 'Form_Id') int formId,
    @Part(name: 'Record_Id') int? recordId,
    @Part(name: 'Record_Json') String recordJson,
    @Part(name: 'isSubmitted') bool isSubmitted,
    @Part(name: 'generalAttachments') List<MultipartFile>? generalAttachments,
    @Part(name: 'additionalVisitAttachments')
    List<MultipartFile>? additionalVisitAttachments,
  );
}
