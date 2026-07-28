// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_checklist_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChecklistRecordsResponse _$ChecklistRecordsResponseFromJson(
  Map<String, dynamic> json,
) => ChecklistRecordsResponse(
  isPassed: json['isPassed'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ChecklistRecordsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChecklistRecordsResponseToJson(
  ChecklistRecordsResponse instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

ChecklistRecordsData _$ChecklistRecordsDataFromJson(
  Map<String, dynamic> json,
) => ChecklistRecordsData(
  list:
      (json['list'] as List<dynamic>?)
          ?.map((e) => ChecklistRecordItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  pageSize: (json['pageSize'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
  pages: (json['pages'] as num?)?.toInt(),
);

Map<String, dynamic> _$ChecklistRecordsDataToJson(
  ChecklistRecordsData instance,
) => <String, dynamic>{
  'list': instance.list.map((e) => e.toJson()).toList(),
  'pageSize': instance.pageSize,
  'page': instance.page,
  'total': instance.total,
  'pages': instance.pages,
};

ChecklistRecordItem _$ChecklistRecordItemFromJson(Map<String, dynamic> json) =>
    ChecklistRecordItem(
      recordId: (json['record_Id'] as num?)?.toInt(),
      formId: (json['form_Id'] as num?)?.toInt(),
      creationDate: json['creation_Date'] as String?,
      assignedDate: json['assigned_Date'] as String?,
      createdBy: json['createdBy'] as String?,
      formTitle: json['form_Title'] as String?,
      recordStatusId: (json['record_Status_Id'] as num?)?.toInt(),
      gpsRequired: json['gpS_Required'] as bool?,
      location: json['location'] as String?,
      formDataRef: json['formDataRef'] as String?,
      workflowId: (json['workflowId'] as num?)?.toInt(),
      defaultDisplayLanguage: json['defaultDisplayLanguage'] as String?,
      formType: json['formType'] as String?,
      formVersion: (json['formVersion'] as num?)?.toInt(),
      recordTagValues:
          (json['recordTagValues'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$ChecklistRecordItemToJson(
  ChecklistRecordItem instance,
) => <String, dynamic>{
  'record_Id': instance.recordId,
  'form_Id': instance.formId,
  'creation_Date': instance.creationDate,
  'assigned_Date': instance.assignedDate,
  'createdBy': instance.createdBy,
  'form_Title': instance.formTitle,
  'record_Status_Id': instance.recordStatusId,
  'gpS_Required': instance.gpsRequired,
  'location': instance.location,
  'formDataRef': instance.formDataRef,
  'workflowId': instance.workflowId,
  'defaultDisplayLanguage': instance.defaultDisplayLanguage,
  'formType': instance.formType,
  'formVersion': instance.formVersion,
  'recordTagValues': instance.recordTagValues,
};

ChecklistAccessResponse _$ChecklistAccessResponseFromJson(
  Map<String, dynamic> json,
) => ChecklistAccessResponse(
  isPassed: json['isPassed'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ChecklistAccessData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChecklistAccessResponseToJson(
  ChecklistAccessResponse instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

ChecklistAccessData _$ChecklistAccessDataFromJson(Map<String, dynamic> json) =>
    ChecklistAccessData(
      formId: (json['formId'] as num?)?.toInt(),
      formTitle: json['formTitle'] as String?,
      formControls: stringOrValueFromJson(json['formControls']),
      companyId: (json['companyId'] as num?)?.toInt(),
      displayOnPage: (json['displayOnPage'] as num?)?.toInt(),
      categoryId: (json['categoryId'] as num?)?.toInt(),
      recordPdfTemplate: json['recordPdfTemplate'] as String?,
      gpsRequired: json['gpsRequired'] as bool?,
      totalRecords: (json['totalRecords'] as num?)?.toInt(),
      workflowId: (json['workflowId'] as num?)?.toInt(),
      workflowName: json['workflowName'] as String?,
      access: json['access'] as String?,
      isMyForm: json['isMyForm'] as bool?,
      isResource: json['isResource'] as bool?,
      isTemplate: json['isTemplate'] as bool?,
      hasApi: json['hasApi'] as bool?,
      version: (json['version'] as num?)?.toInt(),
      defaultDisplayLanguage: json['defaultDisplayLanguage'] as String?,
      formType: json['formType'] as String?,
      fields: json['fields'],
      fieldsTypes: json['fieldsTypes'],
      submitionState: (json['submitionState'] as num?)?.toInt(),
      customerControlKey: json['customerControlKey'] as String?,
      userEmailControlKey: json['userEmailControlKey'] as String?,
      notifyUserOnAssign: json['notifyUserOnAssign'] as bool?,
      allowCalendarView: json['allowCalendarView'] as bool?,
      calendarControlFromKey: json['calendarControlFromKey'] as String?,
      calendarControlToKey: json['calendarControlToKey'] as String?,
      calendarTitleControlKey: json['calendarTitleControlKey'] as String?,
      formTags: json['formTags'] as List<dynamic>? ?? [],
      category: json['category'],
      company: json['company'],
      creator: json['creator'],
      creatorId: (json['creatorId'] as num?)?.toInt(),
      creationDate: json['creationDate'] == null
          ? null
          : DateTime.parse(json['creationDate'] as String),
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      lastUpdateDate: json['lastUpdateDate'] == null
          ? null
          : DateTime.parse(json['lastUpdateDate'] as String),
      isDeleted: json['isDeleted'] as bool?,
    );

Map<String, dynamic> _$ChecklistAccessDataToJson(
  ChecklistAccessData instance,
) => <String, dynamic>{
  'formId': instance.formId,
  'formTitle': instance.formTitle,
  'formControls': stringOrValueToJson(instance.formControls),
  'companyId': instance.companyId,
  'displayOnPage': instance.displayOnPage,
  'categoryId': instance.categoryId,
  'recordPdfTemplate': instance.recordPdfTemplate,
  'gpsRequired': instance.gpsRequired,
  'totalRecords': instance.totalRecords,
  'workflowId': instance.workflowId,
  'workflowName': instance.workflowName,
  'access': instance.access,
  'isMyForm': instance.isMyForm,
  'isResource': instance.isResource,
  'isTemplate': instance.isTemplate,
  'hasApi': instance.hasApi,
  'version': instance.version,
  'defaultDisplayLanguage': instance.defaultDisplayLanguage,
  'formType': instance.formType,
  'fields': instance.fields,
  'fieldsTypes': instance.fieldsTypes,
  'submitionState': instance.submitionState,
  'customerControlKey': instance.customerControlKey,
  'userEmailControlKey': instance.userEmailControlKey,
  'notifyUserOnAssign': instance.notifyUserOnAssign,
  'allowCalendarView': instance.allowCalendarView,
  'calendarControlFromKey': instance.calendarControlFromKey,
  'calendarControlToKey': instance.calendarControlToKey,
  'calendarTitleControlKey': instance.calendarTitleControlKey,
  'formTags': instance.formTags,
  'category': instance.category,
  'company': instance.company,
  'creator': instance.creator,
  'creatorId': instance.creatorId,
  'creationDate': instance.creationDate?.toIso8601String(),
  'updatedBy': instance.updatedBy,
  'lastUpdateDate': instance.lastUpdateDate?.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
