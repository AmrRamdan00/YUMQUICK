import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
import 'empty_cart_widget.dart';

class CartEmptyStateWidget extends StatelessWidget {
  const CartEmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: const Divider(color: AppColors.white, thickness: 1),
        ),
        const SizedBox(height: 20),
        Text(
          'Your cart is empty',
          style: AppTheme.agSubtitle.copyWith(
            color: AppColors.white,
            fontSize: 18,
          ),
        ),
        const Expanded(child: EmptyCartWidget()),
      ],
    );
  }
}
