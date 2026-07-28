import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/Network/api_constants.dart';
import '../../data/models/response_notification.dart';

part 'notification_api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class NotificationApiService {
  factory NotificationApiService(Dio dio, {String baseUrl}) =
      _NotificationApiService;

  @POST(ApiConstants.notification)
  Future<NotificationResponse> getNotification(
    @Query('pageIndex') int pageIndex,
    @Query('pageSize') int pageSize,
    @Body() Map<String, dynamic> body,
  );
}
