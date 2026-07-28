import 'package:runnerapp/core/Network/api_result.dart';
import '../../data/models/request_notification.dart';
import '../../data/models/request_notification_query.dart';
import '../../data/models/response_notification.dart';

abstract class NotificationRepository {
  Future<ApiResult<NotificationResponse>> getNotification(
    RequestNotificationQuery requestQuery,
    RequestNotification requestBody,
  );
}
