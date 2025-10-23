import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/constants/app_assets.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 80),

          // Plus Icon
          Center(
            child: Image.asset(
              AppAssets.plusImage,
              width: 120,
              height: 120,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 40),

          // Text
          Text(
            'Want To Add\nSomething?',
            textAlign: TextAlign.center,
            style: AppTheme.agTitle.copyWith(
              color: AppColors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}
