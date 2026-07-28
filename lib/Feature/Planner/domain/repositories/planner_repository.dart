import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_planner.dart';
import '../../data/models/response_planner.dart';

abstract class PlannerRepository {
  Future<ApiResult<PlannerResponse>> getPlanner(PlannerRequest request);
}
