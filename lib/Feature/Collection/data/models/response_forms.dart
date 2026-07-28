import 'package:json_annotation/json_annotation.dart';

import '../../../../core/Helpers/json_converters.dart';

part 'response_forms.g.dart';

@JsonSerializable(explicitToJson: true)
class FormsResponse {
  final bool? isPassed;
  final String? message;
  final FormsData? data;

  const FormsResponse({this.isPassed, this.message, this.data});

  factory FormsResponse.fromJson(Map<String, dynamic> json) =>
      _$FormsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FormsResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FormsData {
  final List<FormItem> list;
  final int? pageSize;
  final int? page;
  final int? total;
  final int? pages;

  const FormsData({
    this.list = const [],
    this.pageSize,
    this.page,
    this.total,
    this.pages,
  });

  factory FormsData.fromJson(Map<String, dynamic> json) =>
      _$FormsDataFromJson(json);

  Map<String, dynamic> toJson() => _$FormsDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FormItem {
  final int? formId;
  final String? formTitle;

  @JsonKey(fromJson: stringOrValueFromJson, toJson: stringOrValueToJson)
  final String? formControls;

  final int? companyId;
  final int? displayOnPage;
  final int? categoryId;
  final String? recordPdfTemplate;
  final bool? gpsRequired;
  final int? totalRecords;
  final int? workflowId;
  final String? workflowName;
  final String? access;
  final bool? isMyForm;
  final bool? isResource;
  final bool? isTemplate;
  final bool? hasApi;
  final int? version;
  final String? defaultDisplayLanguage;
  final String? formType;

  final dynamic fields;
  final dynamic fieldsTypes;

  final int? submitionState;

  final String? customerControlKey;
  final String? userEmailControlKey;

  final bool? notifyUserOnAssign;
  final bool? allowCalendarView;

  final String? calendarControlFromKey;
  final String? calendarControlToKey;
  final String? calendarTitleControlKey;

  @JsonKey(defaultValue: [])
  final List<dynamic> formTags;

  final dynamic category;
  final dynamic company;
  final dynamic creator;

  final int? creatorId;

  final DateTime? creationDate;

  final int? updatedBy;

  final DateTime? lastUpdateDate;

  final bool? isDeleted;

  const FormItem({
    this.formId,
    this.formTitle,
    this.formControls,
    this.companyId,
    this.displayOnPage,
    this.categoryId,
    this.recordPdfTemplate,
    this.gpsRequired,
    this.totalRecords,
    this.workflowId,
    this.workflowName,
    this.access,
    this.isMyForm,
    this.isResource,
    this.isTemplate,
    this.hasApi,
    this.version,
    this.defaultDisplayLanguage,
    this.formType,
    this.fields,
    this.fieldsTypes,
    this.submitionState,
    this.customerControlKey,
    this.userEmailControlKey,
    this.notifyUserOnAssign,
    this.allowCalendarView,
    this.calendarControlFromKey,
    this.calendarControlToKey,
    this.calendarTitleControlKey,
    this.formTags = const [],
    this.category,
    this.company,
    this.creator,
    this.creatorId,
    this.creationDate,
    this.updatedBy,
    this.lastUpdateDate,
    this.isDeleted,
  });

  factory FormItem.fromJson(Map<String, dynamic> json) =>
      _$FormItemFromJson(json);

  Map<String, dynamic> toJson() => _$FormItemToJson(this);
}
