import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/models/user_model.dart';
import 'profile_drawer_header.dart';
import 'profile_drawer_menu.dart';

typedef LogoutCallback = Future<void> Function(BuildContext context);

class ProfileDrawerContent extends StatelessWidget {
  final UserModel? currentUser;
  final bool isLoading;
  final LogoutCallback onLogout;

  const ProfileDrawerContent({
    super.key,
    required this.currentUser,
    required this.isLoading,
    required this.onLogout,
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
            // Header with user profile
            ProfileDrawerHeader(currentUser: currentUser, isLoading: isLoading),
            // Menu items
            Expanded(child: ProfileDrawerMenu(onLogout: onLogout)),
          ],
        ),
      ),
    );
  }
}
