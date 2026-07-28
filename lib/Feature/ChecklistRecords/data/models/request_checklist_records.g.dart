// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_checklist_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestChecklistRecords _$RequestChecklistRecordsFromJson(
  Map<String, dynamic> json,
) => RequestChecklistRecords(
  fromCreationDate: json['fromCreationDate'] as String?,
  toCreationDate: json['toCreationDate'] as String?,
  formId: (json['formId'] as num).toInt(),
  recordStatus: (json['recordStatus'] as num).toInt(),
  pageIndex: (json['pageIndex'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$RequestChecklistRecordsToJson(
  RequestChecklistRecords instance,
) => <String, dynamic>{
  'fromCreationDate': instance.fromCreationDate,
  'toCreationDate': instance.toCreationDate,
  'formId': instance.formId,
  'recordStatus': instance.recordStatus,
  'pageIndex': instance.pageIndex,
  'pageSize': instance.pageSize,
};
