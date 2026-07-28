import 'package:json_annotation/json_annotation.dart';

part 'visit_types_response.g.dart';

@JsonSerializable()
class VisitTypesApiResponse {
  final bool? isPassed;
  final String? message;
  final List<VisitTypeItem>? data;

  VisitTypesApiResponse({this.isPassed, this.message, this.data});

  factory VisitTypesApiResponse.fromJson(Map<String, dynamic> json) =>
      _$VisitTypesApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VisitTypesApiResponseToJson(this);
}

@JsonSerializable()
class VisitTypeItem {
  @JsonKey(name: 'recordid')
  final int recordId;

  @JsonKey(name: 'recordref')
  final String recordRef;

  @JsonKey(name: 'RecordTagValues')
  final List<String>? recordTagValues;

  @JsonKey(name: 'RecordTagJson')
  final String? recordTagJson;

  final String code;
  final String name;
  final bool? haveMoney;

  VisitTypeItem({
    required this.recordId,
    required this.recordRef,
    this.recordTagValues,
    this.recordTagJson,
    required this.code,
    required this.name,
    this.haveMoney,
  });

  factory VisitTypeItem.fromJson(Map<String, dynamic> json) =>
      _$VisitTypeItemFromJson(json);

  Map<String, dynamic> toJson() => _$VisitTypeItemToJson(this);
}
