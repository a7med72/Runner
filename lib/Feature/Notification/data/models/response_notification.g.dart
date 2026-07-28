// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationResponse _$NotificationResponseFromJson(
  Map<String, dynamic> json,
) => NotificationResponse(
  isPassed: json['isPassed'] as bool,
  message: json['message'] as String,
  data: NotificationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificationResponseToJson(
  NotificationResponse instance,
) => <String, dynamic>{
  'isPassed': instance.isPassed,
  'message': instance.message,
  'data': instance.data,
};

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      list: (json['list'] as List<dynamic>)
          .map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      pages: (json['pages'] as num).toInt(),
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'list': instance.list,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'pages': instance.pages,
    };

NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    NotificationItem(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      message: json['body'] as String,
      createdAt: DateTime.parse(json['creationDate'] as String),
      isRead: json['isRead'] as bool,
    );

Map<String, dynamic> _$NotificationItemToJson(NotificationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.message,
      'creationDate': instance.createdAt.toIso8601String(),
      'isRead': instance.isRead,
    };
