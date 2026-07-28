import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_notification_query.g.dart';

@JsonSerializable()
class RequestNotificationQuery {
  final int pageIndex;
  final int pageSize;

  const RequestNotificationQuery({
    required this.pageIndex,
    required this.pageSize,
  });

  factory RequestNotificationQuery.fromJson(Map<String, dynamic> json) =>
      _$RequestNotificationQueryFromJson(json);

  Map<String, dynamic> toJson() => _$RequestNotificationQueryToJson(this);
}
