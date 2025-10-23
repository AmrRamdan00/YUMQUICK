import 'package:flutter/material.dart';
import '../../../../../data/models/user_model.dart';
import 'profile_drawer_content.dart';

typedef LogoutCallback = Future<void> Function(BuildContext context);

class ProfileDrawerOverlay extends StatelessWidget {
  final VoidCallback? onClose;
  final UserModel? currentUser;
  final bool isLoading;
  final LogoutCallback onLogout;

  const ProfileDrawerOverlay({
    super.key,
    this.onClose,
    required this.currentUser,
    required this.isLoading,
    required this.onLogout,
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
              child: ProfileDrawerContent(
                currentUser: currentUser,
                isLoading: isLoading,
                onLogout: onLogout,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
