// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestNotification _$RequestNotificationFromJson(Map<String, dynamic> json) =>
    RequestNotification(
      isRead: json['isRead'] as bool?,
      userId: (json['userId'] as num).toInt(),
    );

Map<String, dynamic> _$RequestNotificationToJson(
  RequestNotification instance,
) => <String, dynamic>{'isRead': instance.isRead, 'userId': instance.userId};
