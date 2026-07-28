import 'package:json_annotation/json_annotation.dart';

part 'request_planner.g.dart';

@JsonSerializable()
class PlannerRequest {
  @JsonKey(name: 'ShowCompletedForms')
  final bool showCompletedForms;

  @JsonKey(name: 'UserId')
  final int userId;

  const PlannerRequest({
    required this.showCompletedForms,
    required this.userId,
  });

  factory PlannerRequest.fromJson(Map<String, dynamic> json) =>
      _$PlannerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerRequestToJson(this);
}
