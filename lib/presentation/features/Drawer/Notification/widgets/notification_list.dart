import 'package:flutter/material.dart';
import '../../../../../data/models/notification_model.dart';
import 'notification_item.dart';

typedef RefreshCallback = Future<void> Function();

class NotificationList extends StatelessWidget {
  final List<NotificationModel> notifications;
  final bool isLoading;
  final RefreshCallback onRefresh;

  const NotificationList({
    super.key,
    required this.notifications,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return _buildLoadingState();
    }

    if (notifications.isEmpty) {
      return _buildEmptyState();
    }

    return _buildNotificationsList();
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Expanded(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.notifications_off_outlined,
                size: 80,
                color: Colors.white.withOpacity(0.6),
              ),
              const SizedBox(height: 20),
              Text(
                'You have no Notification for now',
                style: TextStyle(
                  fontFamily: 'LeagueSpartan',
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'When you get notifications, they\'ll show up here',
                style: TextStyle(
                  fontFamily: 'LeagueSpartan',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationsList() {
    return RefreshIndicator(
      onRefresh: onRefresh,
      backgroundColor: Colors.white,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return NotificationItem(
            notification: notifications[index],
            onTap: () {
              // TODO: Handle notification tap
              print('Notification tapped: ${notifications[index].title}');
            },
          );
        },
      ),
    );
  }
}
