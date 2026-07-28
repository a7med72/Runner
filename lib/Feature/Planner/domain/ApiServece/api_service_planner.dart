import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/Network/api_constants.dart';
import '../../data/models/response_planner.dart';

part 'api_service_planner.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiServicePlanner {
  factory ApiServicePlanner(Dio dio, {String baseUrl}) = _ApiServicePlanner;

  @GET(ApiConstants.planner)
  Future<PlannerResponse> getPlanner(
    @Query('ShowCompletedForms') bool showCompleted,
    @Query('UserId') int userId,
  );
}
