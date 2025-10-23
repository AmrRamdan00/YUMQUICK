import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class OrderConfirmHeader extends StatelessWidget {
  const OrderConfirmHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 8,
        right: 8,
        bottom: 8,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: AppColors.orangeBase,
          ),
        ),
      ),
    );
  }
}
