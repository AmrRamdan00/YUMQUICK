import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/models/notification_model.dart';
import 'notification_drawer_header.dart';
import 'notification_list.dart';

typedef RefreshCallback = Future<void> Function();

class NotificationDrawerContent extends StatelessWidget {
  final List<NotificationModel> notifications;
  final bool isLoading;
  final RefreshCallback onRefresh;

  const NotificationDrawerContent({
    super.key,
    required this.notifications,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      height: MediaQuery.of(context).size.height,
      decoration: const BoxDecoration(
        color: AppColors.orangeBase,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(80),
          bottomLeft: Radius.circular(80),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header with notification title and icon
            const NotificationDrawerHeader(),
            // Notification list
            Expanded(
              child: NotificationList(
                notifications: notifications,
                isLoading: isLoading,
                onRefresh: onRefresh,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
