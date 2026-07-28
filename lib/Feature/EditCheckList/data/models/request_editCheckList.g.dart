// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_editCheckList.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestEditCheckList _$RequestEditCheckListFromJson(
  Map<String, dynamic> json,
) => RequestEditCheckList(
  formId: (json['formId'] as num).toInt(),
  recordId: (json['recordId'] as num).toInt(),
);

Map<String, dynamic> _$RequestEditCheckListToJson(
  RequestEditCheckList instance,
) => <String, dynamic>{
  'formId': instance.formId,
  'recordId': instance.recordId,
};
