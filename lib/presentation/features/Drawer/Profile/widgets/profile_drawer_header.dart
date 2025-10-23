import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/models/user_model.dart';
import 'user_profile_display.dart';

class ProfileDrawerHeader extends StatelessWidget {
  final UserModel? currentUser;
  final bool isLoading;

  const ProfileDrawerHeader({
    super.key,
    required this.currentUser,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
      child: Row(
        children: [
          // Profile picture
          _buildProfilePicture(),
          const SizedBox(width: 16),
          // User info
          Expanded(
            child: UserProfileDisplay(
              currentUser: currentUser,
              isLoading: isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
        child: const Icon(Icons.person, size: 30, color: AppColors.orangeBase),
      ),
    );
  }
}
