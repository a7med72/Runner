import 'package:runnerapp/core/Network/api_result.dart';

import '../../data/models/request_notification.dart';
import '../../data/models/request_notification_query.dart';
import '../../data/models/response_notification.dart';
import '../repositories/notification_repository.dart';

class NotificationUsecase {
  final NotificationRepository _repository;
  NotificationUsecase(this._repository);

  Future<ApiResult<NotificationResponse>> call(
    RequestNotificationQuery requestQuery,
    RequestNotification requestBody,
  ) async {
    return await _repository.getNotification(requestQuery, requestBody);
  }
}
