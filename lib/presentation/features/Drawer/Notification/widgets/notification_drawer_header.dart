import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/constants/app_assets.dart';

class NotificationDrawerHeader extends StatelessWidget {
  const NotificationDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
      child: Row(
        children: [
          // Notification bell icon
         Padding(
            padding: const EdgeInsets.fromLTRB(60, 0, 0, 0),
            child: SvgPicture.asset(
              AppAssets.notificationIcon2,
              width: 35,
              height: 35,
            ),
          ),
          const SizedBox(width: 16),
          // Title
          const Expanded(
            child: Text(
              'Notifications',
              style: TextStyle(
                fontFamily: 'LeagueSpartan',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
