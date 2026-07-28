 import 'package:json_annotation/json_annotation.dart';

part 'response_planner.g.dart';

@JsonSerializable()
class PlannerResponse {
  final bool isPassed;
  final String message;
  final PlannerData data;

  PlannerResponse({
    required this.isPassed,
    required this.message,
    required this.data,
  });

  factory PlannerResponse.fromJson(Map<String, dynamic> json) =>
      _$PlannerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerResponseToJson(this);
}

@JsonSerializable()
class PlannerData {
  final List<PlannerItem> list;
  final int page;
  final int pageSize;
  final int total;
  final int pages;

  PlannerData({
    required this.list,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.pages,
  });

  factory PlannerData.fromJson(Map<String, dynamic> json) =>
      _$PlannerDataFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerDataToJson(this);
}

@JsonSerializable()
class PlannerItem {
  final int id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final String mode;
  final String color;
  final String days;
  final int userId;
  final int? usersId;
  final int formId;
  final int companyId;
  final bool isCreateFormData;
  final bool useDefaultFormData;
  final String defaultFormData;

  @JsonKey(name: 'is_Need_Delete_FormData')
  final bool isNeedDeleteFormData;

  final int? customerId;

  final List<PlannerFormsData> plannerFormsData;

  final PlannerUser user;

  final PlannerForm form;

  PlannerItem({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.mode,
    required this.color,
    required this.days,
    required this.userId,
    this.usersId,
    required this.formId,
    required this.companyId,
    required this.isCreateFormData,
    required this.useDefaultFormData,
    required this.defaultFormData,
    required this.isNeedDeleteFormData,
    this.customerId,
    required this.plannerFormsData,
    required this.user,
    required this.form,
  });

  factory PlannerItem.fromJson(Map<String, dynamic> json) =>
      _$PlannerItemFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerItemToJson(this);
}

@JsonSerializable()
class PlannerFormsData {
  final int id;
  final int plansChecklistId;
  final int formsDataId;
  final DateTime day;
  final PlannerFormData formsData;

  PlannerFormsData({
    required this.id,
    required this.plansChecklistId,
    required this.formsDataId,
    required this.day,
    required this.formsData,
  });

  factory PlannerFormsData.fromJson(Map<String, dynamic> json) =>
      _$PlannerFormsDataFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerFormsDataToJson(this);
}

@JsonSerializable()
class PlannerFormData {
  final int formDataId;
  final int userId;
  final int formId;
  final int recordStatusId;
  final String formDataRef;
  final DateTime plannerDate;
  final String? location;
  final bool isSubmitted;
  final DateTime? submitDate;

  PlannerFormData({
    required this.formDataId,
    required this.userId,
    required this.formId,
    required this.recordStatusId,
    required this.formDataRef,
    required this.plannerDate,
    this.location,
    required this.isSubmitted,
    this.submitDate,
  });

  factory PlannerFormData.fromJson(Map<String, dynamic> json) =>
      _$PlannerFormDataFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerFormDataToJson(this);
}

@JsonSerializable()
class PlannerUser {
  final int userId;
  final String fullName;
  final String userEmail;
  final String username;

  PlannerUser({
    required this.userId,
    required this.fullName,
    required this.userEmail,
    required this.username,
  });

  factory PlannerUser.fromJson(Map<String, dynamic> json) =>
      _$PlannerUserFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerUserToJson(this);
}

@JsonSerializable()
class PlannerForm {
  final int formId;
  final String formTitle;
  final int? workflowId;

  PlannerForm({required this.formId, required this.formTitle, this.workflowId});

  factory PlannerForm.fromJson(Map<String, dynamic> json) =>
      _$PlannerFormFromJson(json);

  Map<String, dynamic> toJson() => _$PlannerFormToJson(this);
}
