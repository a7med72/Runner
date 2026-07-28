import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Notification/data/models/response_notification.dart'
    as models;
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';

import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/card_customer.dart';
import '../cubit/notification_cubit.dart';
import '../cubit/notification_state.dart';

class NotificationItemWidget extends StatefulWidget {
  const NotificationItemWidget({super.key});

  @override
  State<NotificationItemWidget> createState() => _NotificationItemWidgetState();
}

class _NotificationItemWidgetState extends State<NotificationItemWidget> {
  final ScrollController _scrollController = ScrollController();
  // null = all, true = read, false = unread
  bool? _isReadFilter;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationCubit>().refresh(isRead: _isReadFilter);
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 150) {
        context.read<NotificationCubit>().loadMore(isRead: _isReadFilter);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _applyFilter(bool? isRead) {
    setState(() => _isReadFilter = isRead);
    context.read<NotificationCubit>().refresh(isRead: isRead);
  }

  Widget _buildFilterMenu() {
    return PopupMenuButton<bool?>(
      icon: const Icon(Icons.filter_list),
      onSelected: _applyFilter,
      itemBuilder: (_) => [
        PopupMenuItem(
          value: null,
          child: Text(
            context.tr('all'),
            style: TextStyles.bodyRegularMedium.copyWith(
              color: context.extraColors.text,
            ),
          ),
        ),
        PopupMenuItem(
          value: true,
          child: Text(
            context.tr('read'),
            style: TextStyles.bodyRegularMedium.copyWith(
              color: context.extraColors.text,
            ),
          ),
        ),
        PopupMenuItem(
          value: false,
          child: Text(
            context.tr('unread'),
            style: TextStyles.bodyRegularMedium.copyWith(
              color: context.extraColors.text,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationCubit, NotificationState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          getNotification: (success) {
            debugPrint(
              '✅ Notifications loaded: ${success.response.data.list.length}',
            );
          },
          error: (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        return Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _buildFilterMenu(),
            ),
            Expanded(
              child: state.map(
                initial: (_) =>
                    Center(child: Text(context.tr('no_notifications'))),
                loading: (_) =>
                    const Center(child: CircularProgressIndicator()),
                getNotification: (success) {
                  final notifications = success.response.data.list;

                  if (notifications.isEmpty) {
                    return Center(
                      child: Text(
                        _isReadFilter == false
                            ? context.tr('no_unread_notifications')
                            : context.tr('no_notifications_found'),
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationCard(notifications[index]);
                    },
                  );
                },
                error: (error) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      16.vh,
                      Text(error.message),
                      16.vh,
                      ElevatedButton(
                        onPressed: () => context
                            .read<NotificationCubit>()
                            .refresh(isRead: _isReadFilter),
                        child: Text(context.tr('retry')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNotificationCard(models.NotificationItem notification) {
    return CardCustomer(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: notification.isRead
                    ? context.colors.surface
                    : context.colors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications,
                color: notification.isRead
                    ? context.extraColors.text
                    : context.colors.primary,
              ),
            ),
            12.vw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyles.bodyRegularLarg.copyWith(
                      color: context.extraColors.text,
                      fontWeight: notification.isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ),
                  4.vh,
                  Text(
                    notification.message,
                    style: TextStyles.bodyRegularSmall.copyWith(
                      color: context.extraColors.text,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  4.vh,
                  Text(
                    _formatDate(notification.createdAt),
                    style: TextStyles.bodyRegularSmall.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
