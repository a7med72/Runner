// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_planner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlannerResponse _$PlannerResponseFromJson(Map<String, dynamic> json) =>
    PlannerResponse(
      isPassed: json['isPassed'] as bool,
      message: json['message'] as String,
      data: PlannerData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlannerResponseToJson(PlannerResponse instance) =>
    <String, dynamic>{
      'isPassed': instance.isPassed,
      'message': instance.message,
      'data': instance.data,
    };

PlannerData _$PlannerDataFromJson(Map<String, dynamic> json) => PlannerData(
  list: (json['list'] as List<dynamic>)
      .map((e) => PlannerItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  pages: (json['pages'] as num).toInt(),
);

Map<String, dynamic> _$PlannerDataToJson(PlannerData instance) =>
    <String, dynamic>{
      'list': instance.list,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'pages': instance.pages,
    };

PlannerItem _$PlannerItemFromJson(Map<String, dynamic> json) => PlannerItem(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  mode: json['mode'] as String,
  color: json['color'] as String,
  days: json['days'] as String,
  userId: (json['userId'] as num).toInt(),
  usersId: (json['usersId'] as num?)?.toInt(),
  formId: (json['formId'] as num).toInt(),
  companyId: (json['companyId'] as num).toInt(),
  isCreateFormData: json['isCreateFormData'] as bool,
  useDefaultFormData: json['useDefaultFormData'] as bool,
  defaultFormData: json['defaultFormData'] as String,
  isNeedDeleteFormData: json['is_Need_Delete_FormData'] as bool,
  customerId: (json['customerId'] as num?)?.toInt(),
  plannerFormsData: (json['plannerFormsData'] as List<dynamic>)
      .map((e) => PlannerFormsData.fromJson(e as Map<String, dynamic>))
      .toList(),
  user: PlannerUser.fromJson(json['user'] as Map<String, dynamic>),
  form: PlannerForm.fromJson(json['form'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlannerItemToJson(PlannerItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'mode': instance.mode,
      'color': instance.color,
      'days': instance.days,
      'userId': instance.userId,
      'usersId': instance.usersId,
      'formId': instance.formId,
      'companyId': instance.companyId,
      'isCreateFormData': instance.isCreateFormData,
      'useDefaultFormData': instance.useDefaultFormData,
      'defaultFormData': instance.defaultFormData,
      'is_Need_Delete_FormData': instance.isNeedDeleteFormData,
      'customerId': instance.customerId,
      'plannerFormsData': instance.plannerFormsData,
      'user': instance.user,
      'form': instance.form,
    };

PlannerFormsData _$PlannerFormsDataFromJson(Map<String, dynamic> json) =>
    PlannerFormsData(
      id: (json['id'] as num).toInt(),
      plansChecklistId: (json['plansChecklistId'] as num).toInt(),
      formsDataId: (json['formsDataId'] as num).toInt(),
      day: DateTime.parse(json['day'] as String),
      formsData: PlannerFormData.fromJson(
        json['formsData'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PlannerFormsDataToJson(PlannerFormsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'plansChecklistId': instance.plansChecklistId,
      'formsDataId': instance.formsDataId,
      'day': instance.day.toIso8601String(),
      'formsData': instance.formsData,
    };

PlannerFormData _$PlannerFormDataFromJson(Map<String, dynamic> json) =>
    PlannerFormData(
      formDataId: (json['formDataId'] as num).toInt(),
      userId: (json['userId'] as num).toInt(),
      formId: (json['formId'] as num).toInt(),
      recordStatusId: (json['recordStatusId'] as num).toInt(),
      formDataRef: json['formDataRef'] as String,
      plannerDate: DateTime.parse(json['plannerDate'] as String),
      location: json['location'] as String?,
      isSubmitted: json['isSubmitted'] as bool,
      submitDate: json['submitDate'] == null
          ? null
          : DateTime.parse(json['submitDate'] as String),
    );

Map<String, dynamic> _$PlannerFormDataToJson(PlannerFormData instance) =>
    <String, dynamic>{
      'formDataId': instance.formDataId,
      'userId': instance.userId,
      'formId': instance.formId,
      'recordStatusId': instance.recordStatusId,
      'formDataRef': instance.formDataRef,
      'plannerDate': instance.plannerDate.toIso8601String(),
      'location': instance.location,
      'isSubmitted': instance.isSubmitted,
      'submitDate': instance.submitDate?.toIso8601String(),
    };

PlannerUser _$PlannerUserFromJson(Map<String, dynamic> json) => PlannerUser(
  userId: (json['userId'] as num).toInt(),
  fullName: json['fullName'] as String,
  userEmail: json['userEmail'] as String,
  username: json['username'] as String,
);

Map<String, dynamic> _$PlannerUserToJson(PlannerUser instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'fullName': instance.fullName,
      'userEmail': instance.userEmail,
      'username': instance.username,
    };

PlannerForm _$PlannerFormFromJson(Map<String, dynamic> json) => PlannerForm(
  formId: (json['formId'] as num).toInt(),
  formTitle: json['formTitle'] as String,
  workflowId: (json['workflowId'] as num?)?.toInt(),
);

Map<String, dynamic> _$PlannerFormToJson(PlannerForm instance) =>
    <String, dynamic>{
      'formId': instance.formId,
      'formTitle': instance.formTitle,
      'workflowId': instance.workflowId,
    };
