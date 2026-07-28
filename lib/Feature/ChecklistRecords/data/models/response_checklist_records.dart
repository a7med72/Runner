import 'package:json_annotation/json_annotation.dart';

import '../../../../core/Helpers/json_converters.dart';

part 'response_checklist_records.g.dart';

// ─── ReadFormRecords response ───────────────────────────────────────────────

@JsonSerializable(explicitToJson: true)
class ChecklistRecordsResponse {
  final bool? isPassed;
  final String? message;
  final ChecklistRecordsData? data;

  const ChecklistRecordsResponse({this.isPassed, this.message, this.data});

  factory ChecklistRecordsResponse.fromJson(Map<String, dynamic> json) =>
      _$ChecklistRecordsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChecklistRecordsResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChecklistRecordsData {
  final List<ChecklistRecordItem> list;
  final int? pageSize;
  final int? page;
  final int? total;
  final int? pages;

  const ChecklistRecordsData({
    this.list = const [],
    this.pageSize,
    this.page,
    this.total,
    this.pages,
  });

  factory ChecklistRecordsData.fromJson(Map<String, dynamic> json) =>
      _$ChecklistRecordsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ChecklistRecordsDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChecklistRecordItem {
  @JsonKey(name: 'record_Id')
  final int? recordId;

  @JsonKey(name: 'form_Id')
  final int? formId;

  @JsonKey(name: 'creation_Date')
  final String? creationDate;

  @JsonKey(name: 'assigned_Date')
  final String? assignedDate;

  final String? createdBy;

  @JsonKey(name: 'form_Title')
  final String? formTitle;

  @JsonKey(name: 'record_Status_Id')
  final int? recordStatusId;

  @JsonKey(name: 'gpS_Required')
  final bool? gpsRequired;

  final String? location;
  final String? formDataRef;
  final int? workflowId;
  final String? defaultDisplayLanguage;
  final String? formType;
  final int? formVersion;

  @JsonKey(defaultValue: [])
  final List<String> recordTagValues;

  const ChecklistRecordItem({
    this.recordId,
    this.formId,
    this.creationDate,
    this.assignedDate,
    this.createdBy,
    this.formTitle,
    this.recordStatusId,
    this.gpsRequired,
    this.location,
    this.formDataRef,
    this.workflowId,
    this.defaultDisplayLanguage,
    this.formType,
    this.formVersion,
    this.recordTagValues = const [],
  });

  factory ChecklistRecordItem.fromJson(Map<String, dynamic> json) =>
      _$ChecklistRecordItemFromJson(json);

  Map<String, dynamic> toJson() => _$ChecklistRecordItemToJson(this);
}

// ─── GetChecklistUserAccess response ────────────────────────────────────────

@JsonSerializable(explicitToJson: true)
class ChecklistAccessResponse {
  final bool? isPassed;
  final String? message;
  final ChecklistAccessData? data;

  const ChecklistAccessResponse({this.isPassed, this.message, this.data});

  factory ChecklistAccessResponse.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAccessResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChecklistAccessResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChecklistAccessData {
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

  const ChecklistAccessData({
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

  factory ChecklistAccessData.fromJson(Map<String, dynamic> json) =>
      _$ChecklistAccessDataFromJson(json);

  Map<String, dynamic> toJson() => _$ChecklistAccessDataToJson(this);
}
