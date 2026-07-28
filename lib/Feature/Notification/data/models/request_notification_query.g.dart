// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_notification_query.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestNotificationQuery _$RequestNotificationQueryFromJson(
  Map<String, dynamic> json,
) => RequestNotificationQuery(
  pageIndex: (json['pageIndex'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$RequestNotificationQueryToJson(
  RequestNotificationQuery instance,
) => <String, dynamic>{
  'pageIndex': instance.pageIndex,
  'pageSize': instance.pageSize,
};
