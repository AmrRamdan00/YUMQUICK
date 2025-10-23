import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/app_colors.dart';

class ProfileDrawerItem extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback? onTap;
  final bool showDivider;
  final IconData? iconData;
  final double iconWidth;
  final double iconHeight;

  const ProfileDrawerItem({
    super.key,
    required this.iconPath,
    required this.title,
    this.onTap,
    this.showDivider = true,
    this.iconData,
    this.iconWidth = 24,
    this.iconHeight = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          splashColor: Colors.white.withOpacity(0.1),
          highlightColor: Colors.white.withOpacity(0.05),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: SvgPicture.asset(iconPath, width: iconWidth, height: iconHeight),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'LeagueSpartan',
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: AppColors.yellow2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            color: Colors.white.withOpacity(0.3),
          ),
      ],
    );
  }
}
