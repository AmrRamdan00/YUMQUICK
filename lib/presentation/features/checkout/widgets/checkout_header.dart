import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class CheckoutHeader extends StatelessWidget {
  final VoidCallback onBackPressed;

  const CheckoutHeader({super.key, required this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 24,
        right: 24,
        bottom: 20,
      ),
      decoration: const BoxDecoration(color: AppColors.yellowBase),
      child: Row(
        children: [
          // Back button - matching login screen style
          IconButton(
            onPressed: onBackPressed,
            icon: const Icon(
              Icons.arrow_back_ios,
              size: 16,
              color: AppColors.orangeBase,
            ),
          ),

          // Title
          Expanded(
            child: Text(
              'Confirm Order',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'LeagueSpartan',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.font2, // White color
              ),
            ),
          ),

          // Placeholder for symmetry
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}
