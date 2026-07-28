import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Auth/data/datasources/auth_local_datasource.dart';
import 'package:runnerapp/Feature/Notification/data/models/request_notification.dart';
import 'package:runnerapp/Feature/Notification/data/models/request_notification_query.dart';
import 'package:runnerapp/Feature/Notification/data/models/response_notification.dart';
import 'package:runnerapp/Feature/Notification/presentation/cubit/notification_state.dart';

import '../../../../core/Network/api_result.dart';
import '../../domain/usecases/notification_usecase.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationUsecase _notificationUseCase;
  final AuthLocalDataSource _authLocalDataSource;

  NotificationCubit(this._notificationUseCase, this._authLocalDataSource)
    : super(const NotificationState.initial());

  // Pagination variables
  int _currentPage = 1;
  final int _pageSize = 10;

  bool _isLoading = false;
  bool _hasMore = true;

  final List<NotificationItem> _notifications = [];

  List<NotificationItem> get notifications => _notifications;
  bool get hasMore => _hasMore;

  /// Get userId from cached login response
  int _getUserId() {
    final userId = _authLocalDataSource.getUserId();
    if (userId == null) {
      debugPrint('⚠️ Warning: UserId not found in cache, using default 0');
      return 0;
    }
    debugPrint('✅ Found UserId from cache: $userId');
    return userId;
  }

  /// First load / Refresh
  Future<void> refresh({required bool? isRead}) async {
    _currentPage = 1;
    _hasMore = true;
    _notifications.clear();

    emit(const NotificationState.loading());

    await _loadPage(isRead: isRead);
  }

  /// Load next page
  Future<void> loadMore({required bool? isRead}) async {
    if (_isLoading || !_hasMore) return;

    await _loadPage(isRead: isRead);
  }

  /// Fetch page
  Future<void> _loadPage({required bool? isRead}) async {
    _isLoading = true;

    final userId = _getUserId();

    debugPrint(
      '📤 Fetching notifications: page=$_currentPage, pageSize=$_pageSize, userId=$userId',
    );

    final requestQuery = RequestNotificationQuery(
      pageIndex: _currentPage,
      pageSize: _pageSize,
    );

    final requestBody = RequestNotification(
      userId: userId,
      isRead: isRead, // Can be changed to filter read/unread notifications
    );

    final result = await _notificationUseCase.call(requestQuery, requestBody);

    result.map(
      success: (success) {
        final response = success.data;

        debugPrint(
          '✅ Notifications fetched: ${response.data.list.length} items (Page ${response.data.page}/${response.data.pages})',
        );

        _notifications.addAll(response.data.list);

        _hasMore = _currentPage < response.data.pages;

        _currentPage++;

        emit(
          NotificationState.getNotification(
            NotificationResponse(
              isPassed: response.isPassed,
              message: response.message,
              data: NotificationData(
                list: List<NotificationItem>.from(_notifications),
                page: response.data.page,
                pageSize: response.data.pageSize,
                total: response.data.total,
                pages: response.data.pages,
              ),
            ),
          ),
        );
      },
      failure: (failure) {
        debugPrint(
          '❌ Failed to fetch notifications: ${failure.errorHandler.error.message}',
        );
        emit(NotificationState.error(failure.errorHandler.error.message));
      },
    );

    _isLoading = false;
  }
}
