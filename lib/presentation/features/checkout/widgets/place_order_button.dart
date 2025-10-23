import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class PlaceOrderButton extends StatelessWidget {
  final double total;
  final VoidCallback onPressed;

  const PlaceOrderButton({
    super.key,
    required this.total,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellow2,
          foregroundColor: AppColors.orangeBase,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: Text(
          'Place Order',
          style: AppTheme.agSubtitle.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.orangeBase,
          ),
        ),
      ),
    );
  }
}
