// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_types_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisitTypesApiResponse _$VisitTypesApiResponseFromJson(
  Map<String, dynamic> json,
) => VisitTypesApiResponse(
  isPassed: json['isPassed'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => VisitTypeItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VisitTypesApiResponseToJson(
  VisitTypesApiResponse instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data,
};

VisitTypeItem _$VisitTypeItemFromJson(Map<String, dynamic> json) =>
    VisitTypeItem(
      recordId: (json['recordid'] as num).toInt(),
      recordRef: json['recordref'] as String,
      recordTagValues: (json['RecordTagValues'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      recordTagJson: json['RecordTagJson'] as String?,
      code: json['code'] as String,
      name: json['name'] as String,
      haveMoney: json['haveMoney'] as bool?,
    );

Map<String, dynamic> _$VisitTypeItemToJson(VisitTypeItem instance) =>
    <String, dynamic>{
      'recordid': instance.recordId,
      'recordref': instance.recordRef,
      'RecordTagValues': instance.recordTagValues,
      'RecordTagJson': instance.recordTagJson,
      'code': instance.code,
      'name': instance.name,
      'haveMoney': instance.haveMoney,
    };
