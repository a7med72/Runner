import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:runnerapp/Feature/Collection/data/models/response_forms.dart';

import '../../../../core/Network/api_constants.dart';

part 'api_service_collection.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiServiceCollection {
  factory ApiServiceCollection(Dio dio, {String baseUrl}) = _ApiServiceCollection;

  @GET(ApiConstants.collection)
  Future<FormsResponse> getCollection(
    @Query('categoryId') int categoryId,
    @Query('userId') int userId,
    @Query('formId') int? formId,
    @Query('pageIndex') int pageIndex,
    @Query('pageSize') int pageSize,
  );
}
