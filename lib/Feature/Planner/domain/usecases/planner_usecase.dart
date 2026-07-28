
import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_planner.dart';
import '../../data/models/response_planner.dart';
import '../repositories/planner_repository.dart';

class PlannerUsecase {
  final PlannerRepository _repository;
  PlannerUsecase(this._repository);

  Future<ApiResult<PlannerResponse>> call(PlannerRequest request) async {
    return await _repository.getPlanner(request);
  }
}
