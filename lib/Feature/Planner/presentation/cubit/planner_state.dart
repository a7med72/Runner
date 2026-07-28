import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/response_planner.dart';

part 'planner_state.freezed.dart';

@freezed
class PlannerState with _$PlannerState {
  const factory PlannerState.initial() = _Initial;
  const factory PlannerState.loading() = _Loading;
  const factory PlannerState.getPlanner(PlannerResponse response) = _GetPlanner;
  const factory PlannerState.error(String message) = _Error;
}
