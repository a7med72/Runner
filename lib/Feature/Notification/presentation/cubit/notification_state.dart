import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/response_notification.dart';

part 'notification_state.freezed.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = _Initial;
  const factory NotificationState.loading() = _Loading;
  const factory NotificationState.getNotification(
    NotificationResponse response,
  ) = _GetNotification;
  const factory NotificationState.error(String message) = _Error;
}
