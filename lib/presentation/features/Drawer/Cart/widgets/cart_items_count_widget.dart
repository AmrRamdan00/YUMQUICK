import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class CartItemsCountWidget extends StatelessWidget {
  final int totalQuantity;

  const CartItemsCountWidget({super.key, required this.totalQuantity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Center(
          child: Text(
            'You have $totalQuantity items in the cart',
            style: AppTheme.agParagraph.copyWith(
              color: AppColors.white,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
