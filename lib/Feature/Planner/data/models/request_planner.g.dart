// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_planner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlannerRequest _$PlannerRequestFromJson(Map<String, dynamic> json) =>
    PlannerRequest(
      showCompletedForms: json['ShowCompletedForms'] as bool,
      userId: (json['UserId'] as num).toInt(),
    );

Map<String, dynamic> _$PlannerRequestToJson(PlannerRequest instance) =>
    <String, dynamic>{
      'ShowCompletedForms': instance.showCompletedForms,
      'UserId': instance.userId,
    };
