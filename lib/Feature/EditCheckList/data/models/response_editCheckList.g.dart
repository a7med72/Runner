// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_editCheckList.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditCheckListApiResponse _$EditCheckListApiResponseFromJson(
  Map<String, dynamic> json,
) => EditCheckListApiResponse(
  isPassed: json['isPassed'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : EditCheckListResponse.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EditCheckListApiResponseToJson(
  EditCheckListApiResponse instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data,
};

RecordField _$RecordFieldFromJson(Map<String, dynamic> json) =>
    RecordField(name: json['name'] as String, value: json['value']);

Map<String, dynamic> _$RecordFieldToJson(RecordField instance) =>
    <String, dynamic>{'name': instance.name, 'value': instance.value};

FormLayoutComponent _$FormLayoutComponentFromJson(Map<String, dynamic> json) =>
    FormLayoutComponent(
      key: json['key'] as String?,
      label: json['label'] as String?,
      type: json['type'] as String?,
      defaultValue: json['defaultValue'],
    );

Map<String, dynamic> _$FormLayoutComponentToJson(
  FormLayoutComponent instance,
) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'type': instance.type,
  'defaultValue': instance.defaultValue,
};

EditCheckListResponse _$EditCheckListResponseFromJson(
  Map<String, dynamic> json,
) => EditCheckListResponse(
  formId: (json['form_Id'] as num).toInt(),
  formLayout: stringOrValueFromJson(json['form_Layout']),
  formTitle: json['formTitle'] as String?,
  defaultDisplayLanguage: json['defaultDisplayLanguage'] as String?,
  formType: json['formType'] as String?,
  isResource: json['isResource'] as bool?,
  recordId: (json['record_Id'] as num?)?.toInt(),
  recordJson: stringOrValueFromJson(json['record_Json']),
  formDataRef: json['formDataRef'] as String?,
  location: json['location'] as String?,
  gpsRequired: json['gpsRequired'] as bool?,
  recordStatusId: (json['recordStatusId'] as num?)?.toInt(),
  workflowId: (json['workflowId'] as num?)?.toInt(),
  creationDate: json['creationDate'] as String?,
  recordTagValues: json['recordTagValues'] as List<dynamic>?,
  workflowCompleted: json['workflowCompleted'] as bool?,
  access: json['access'] as String?,
  submitionState: (json['submitionState'] as num?)?.toInt(),
  customerId: (json['customerId'] as num?)?.toInt(),
);

Map<String, dynamic> _$EditCheckListResponseToJson(
  EditCheckListResponse instance,
) => <String, dynamic>{
  'form_Id': instance.formId,
  'form_Layout': stringOrValueToJson(instance.formLayout),
  'formTitle': instance.formTitle,
  'defaultDisplayLanguage': instance.defaultDisplayLanguage,
  'formType': instance.formType,
  'isResource': instance.isResource,
  'record_Id': instance.recordId,
  'record_Json': stringOrValueToJson(instance.recordJson),
  'formDataRef': instance.formDataRef,
  'location': instance.location,
  'gpsRequired': instance.gpsRequired,
  'recordStatusId': instance.recordStatusId,
  'workflowId': instance.workflowId,
  'creationDate': instance.creationDate,
  'recordTagValues': instance.recordTagValues,
  'workflowCompleted': instance.workflowCompleted,
  'access': instance.access,
  'submitionState': instance.submitionState,
  'customerId': instance.customerId,
};
