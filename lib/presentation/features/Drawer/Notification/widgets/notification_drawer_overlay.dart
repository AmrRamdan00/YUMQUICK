import 'package:flutter/material.dart';
import '../../../../../data/models/notification_model.dart';
import 'notification_drawer_content.dart';

typedef RefreshCallback = Future<void> Function();

class NotificationDrawerOverlay extends StatelessWidget {
  final VoidCallback? onClose;
  final List<NotificationModel> notifications;
  final bool isLoading;
  final RefreshCallback onRefresh;

  const NotificationDrawerOverlay({
    super.key,
    this.onClose,
    required this.notifications,
    required this.isLoading,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: () {
          // Close drawer when tapping on the overlay area
          if (onClose != null) {
            onClose!();
          } else {
            Navigator.pop(context);
          }
        },
        child: Row(
          children: [
            // Overlay area (left side) - tap to close
            Expanded(
              child: Container(
                color: Colors.transparent,
                child: const SizedBox.expand(),
              ),
            ),
            // Drawer content (right side)
            GestureDetector(
              onTap: () {
                // Prevent closing when tapping on drawer content
                // Do nothing - this stops the tap from propagating to the parent
              },
              child: NotificationDrawerContent(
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
