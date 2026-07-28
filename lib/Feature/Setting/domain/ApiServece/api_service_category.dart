import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:runnerapp/Feature/Home/data/models/response_category.dart';

import '../../../../core/Network/api_constants.dart';

part 'api_service_category.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiServiceCategory {
  factory ApiServiceCategory(Dio dio, {String baseUrl}) = _ApiServiceCategory;

  @GET(ApiConstants.categories)
  Future<CategoryResponse> getCategory(
    @Query('pageIndex') int pageIndex,
    @Query('pageSize') int pageSize,
  );
}
