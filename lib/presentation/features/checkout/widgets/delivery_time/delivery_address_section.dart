import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class DeliveryAddressSection extends StatelessWidget {
  final String address;

  const DeliveryAddressSection({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          'Shipping Address',
          style: AppTheme.agSubtitle.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.font,
          ),
        ),

        const SizedBox(height: 12),

        // Address display field
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.yellow2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.yellowBase.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            address,
            style: AppTheme.agParagraph.copyWith(
              fontSize: 14,
              color: AppColors.font,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
