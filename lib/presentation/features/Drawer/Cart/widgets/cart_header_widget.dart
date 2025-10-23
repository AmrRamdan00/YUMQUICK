import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project/core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class CartHeaderWidget extends StatelessWidget {
  const CartHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(120, 16, 20, 16),
      child: Row(
        children: [
          SvgPicture.asset(AppAssets.cartIcon, width: 40, height: 38),
          const SizedBox(width: 12),
          Text(
            'Cart',
            style: AppTheme.agTitle.copyWith(
              color: AppColors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
