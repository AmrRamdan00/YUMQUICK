import 'package:flutter/material.dart';
import '../widgets/notification_drawer_overlay.dart';
import '../../../../../data/models/notification_model.dart';

class NotificationDrawer extends StatefulWidget {
  final VoidCallback? onClose;

  const NotificationDrawer({super.key, this.onClose});

  @override
  State<NotificationDrawer> createState() => _NotificationDrawerState();
}

class _NotificationDrawerState extends State<NotificationDrawer> {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Initialize with empty list - no loading needed
    _notifications = [];
  }

  Future<void> _refreshNotifications() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading notifications
    await Future.delayed(const Duration(milliseconds: 300));

    setState(() {
      // For now, keep empty list to show empty state
      _notifications = [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return NotificationDrawerOverlay(
      onClose: widget.onClose,
      notifications: _notifications,
      isLoading: _isLoading,
      onRefresh: _refreshNotifications,
    );
  }
}
