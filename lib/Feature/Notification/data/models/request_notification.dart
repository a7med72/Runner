import 'package:json_annotation/json_annotation.dart';

part 'request_notification.g.dart';

@JsonSerializable()
class RequestNotification {
  final bool? isRead;
  final int userId;

  const RequestNotification({this.isRead, required this.userId});

  factory RequestNotification.fromJson(Map<String, dynamic> json) =>
      _$RequestNotificationFromJson(json);

  Map<String, dynamic> toJson() => _$RequestNotificationToJson(this);
}
