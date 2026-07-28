import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_editCheckList.g.dart';

@JsonSerializable()
class RequestEditCheckList {
  final int formId;
  final int recordId;
  const RequestEditCheckList({required this.formId, required this.recordId});
  factory RequestEditCheckList.fromJson(Map<String, dynamic> json) =>
      _$RequestEditCheckListFromJson(json);

  Map<String, dynamic> toJson() => _$RequestEditCheckListToJson(this);
}
