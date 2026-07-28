import 'package:json_annotation/json_annotation.dart';

import '../../../../core/Helpers/json_converters.dart';

part 'response_editCheckList.g.dart';

@JsonSerializable()
class EditCheckListApiResponse {
  final bool? isPassed;
  final String? message;
  final EditCheckListResponse? data;

  const EditCheckListApiResponse({this.isPassed, this.message, this.data});

  factory EditCheckListApiResponse.fromJson(Map<String, dynamic> json) =>
      _$EditCheckListApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EditCheckListApiResponseToJson(this);
}

@JsonSerializable()
class RecordField {
  final String name;
  final dynamic value;

  const RecordField({required this.name, required this.value});

  factory RecordField.fromJson(Map<String, dynamic> json) =>
      _$RecordFieldFromJson(json);

  Map<String, dynamic> toJson() => _$RecordFieldToJson(this);
}

@JsonSerializable()
class FormLayoutComponent {
  final String? key;
  final String? label;
  final String? type;
  final dynamic defaultValue;

  const FormLayoutComponent({this.key, this.label, this.type, this.defaultValue});

  factory FormLayoutComponent.fromJson(Map<String, dynamic> json) =>
      _$FormLayoutComponentFromJson(json);

  Map<String, dynamic> toJson() => _$FormLayoutComponentToJson(this);
}

@JsonSerializable()
class EditCheckListResponse {
  @JsonKey(name: 'form_Id')
  final int formId;

  @JsonKey(name: 'form_Layout', fromJson: stringOrValueFromJson, toJson: stringOrValueToJson)
  final String formLayout;

  final String? formTitle;
  final String? defaultDisplayLanguage;
  final String? formType;
  final bool? isResource;

  @JsonKey(name: 'record_Id')
  final int? recordId;

  @JsonKey(name: 'record_Json', fromJson: stringOrValueFromJson, toJson: stringOrValueToJson)
  final String? recordJson;

  final String? formDataRef;
  final String? location;
  final bool? gpsRequired;
  final int? recordStatusId;
  final int? workflowId;
  final String? creationDate;
  final List<dynamic>? recordTagValues;
  final bool? workflowCompleted;
  final String? access;
  final int? submitionState;
  final int? customerId;

  EditCheckListResponse({
    required this.formId,
    required this.formLayout,
    this.formTitle,
    this.defaultDisplayLanguage,
    this.formType,
    this.isResource,
    this.recordId,
    this.recordJson,
    this.formDataRef,
    this.location,
    this.gpsRequired,
    this.recordStatusId,
    this.workflowId,
    this.creationDate,
    this.recordTagValues,
    this.workflowCompleted,
    this.access,
    this.submitionState,
    this.customerId,
  });

  List<FormLayoutComponent> get parsedFormLayout {
    return decodeJsonList<FormLayoutComponent>(
      formLayout,
      FormLayoutComponent.fromJson,
    );
  }

  List<RecordField> get parsedRecordJson {
    if (recordJson == null) return [];
    return decodeJsonList<RecordField>(
      recordJson,
      RecordField.fromJson,
    );
  }

  String? getRecordValue(String name) {
    final field = parsedRecordJson.where((e) => e.name == name).firstOrNull;
    return field?.value?.toString();
  }

  String? getLabelByKey(String key) {
    final component = parsedFormLayout.where((e) => e.key == key).firstOrNull;
    return component?.label;
  }

  factory EditCheckListResponse.fromJson(Map<String, dynamic> json) =>
      _$EditCheckListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EditCheckListResponseToJson(this);
}
