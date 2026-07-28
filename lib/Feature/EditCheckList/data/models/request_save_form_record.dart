import 'package:json_annotation/json_annotation.dart';

part 'request_save_form_record.g.dart';

@JsonSerializable()
class RequestSaveFormRecord {
  @JsonKey(name: 'Form_Id')
  final int formId;

  @JsonKey(name: 'Record_Id')
  final int? recordId;

  @JsonKey(name: 'Record_Json')
  final String recordJson;

  @JsonKey(name: 'isSubmitted')
  final bool isSubmitted;

  const RequestSaveFormRecord({
    required this.formId,
    this.recordId,
    required this.recordJson,
    required this.isSubmitted,
  });

  factory RequestSaveFormRecord.fromJson(Map<String, dynamic> json) =>
      _$RequestSaveFormRecordFromJson(json);

  Map<String, dynamic> toJson() => _$RequestSaveFormRecordToJson(this);
}

@JsonSerializable()
class ResponseSaveFormRecord {
  final bool? isPassed;
  final String? message;
  final SaveFormRecordData? data;

  const ResponseSaveFormRecord({this.isPassed, this.message, this.data});

  factory ResponseSaveFormRecord.fromJson(Map<String, dynamic> json) =>
      _$ResponseSaveFormRecordFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseSaveFormRecordToJson(this);
}

@JsonSerializable()
class SaveFormRecordData {
  final int? recordId;

  const SaveFormRecordData({this.recordId});

  factory SaveFormRecordData.fromJson(Map<String, dynamic> json) =>
      _$SaveFormRecordDataFromJson(json);

  Map<String, dynamic> toJson() => _$SaveFormRecordDataToJson(this);
}
