// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_save_form_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestSaveFormRecord _$RequestSaveFormRecordFromJson(
  Map<String, dynamic> json,
) => RequestSaveFormRecord(
  formId: (json['Form_Id'] as num).toInt(),
  recordId: (json['Record_Id'] as num?)?.toInt(),
  recordJson: json['Record_Json'] as String,
  isSubmitted: json['isSubmitted'] as bool,
);

Map<String, dynamic> _$RequestSaveFormRecordToJson(
  RequestSaveFormRecord instance,
) => <String, dynamic>{
  'Form_Id': instance.formId,
  'Record_Id': instance.recordId,
  'Record_Json': instance.recordJson,
  'isSubmitted': instance.isSubmitted,
};

ResponseSaveFormRecord _$ResponseSaveFormRecordFromJson(
  Map<String, dynamic> json,
) => ResponseSaveFormRecord(
  isPassed: json['isPassed'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : SaveFormRecordData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResponseSaveFormRecordToJson(
  ResponseSaveFormRecord instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data,
};

SaveFormRecordData _$SaveFormRecordDataFromJson(Map<String, dynamic> json) =>
    SaveFormRecordData(recordId: (json['recordId'] as num?)?.toInt());

Map<String, dynamic> _$SaveFormRecordDataToJson(SaveFormRecordData instance) =>
    <String, dynamic>{'recordId': instance.recordId};
