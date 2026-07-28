import 'package:json_annotation/json_annotation.dart';

part 'response_notification.g.dart';

@JsonSerializable()
class NotificationResponse {
  final bool isPassed;
  final String message;
  final NotificationData data;

  NotificationResponse({
    required this.isPassed,
    required this.message,
    required this.data,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationResponseToJson(this);
}

@JsonSerializable()
class NotificationData {
  final List<NotificationItem> list;
  final int page;
  final int pageSize;
  final int total;
  final int pages;

  NotificationData({
    required this.list,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.pages,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}

@JsonSerializable()
class NotificationItem {
  final int id;
  final String title;
  @JsonKey(name: 'body')
  final String message;
  @JsonKey(name: 'creationDate')
  final DateTime createdAt;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
    required this.isRead,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemToJson(this);
}
