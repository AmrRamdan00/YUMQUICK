import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class PriceBreakdownSection extends StatelessWidget {
  final double subtotal;
  final double taxAmount;
  final double deliveryFee;
  final double total;

  const PriceBreakdownSection({
    super.key,
    required this.subtotal,
    required this.taxAmount,
    required this.deliveryFee,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          // Subtotal row
          _buildPriceRow(label: 'Subtotal', amount: subtotal, isTotal: false),

          const SizedBox(height: 12),

          // Tax and Fees row
          _buildPriceRow(
            label: 'Tax and Fees',
            amount: taxAmount,
            isTotal: false,
          ),

          const SizedBox(height: 12),

          // Delivery row
          _buildPriceRow(
            label: 'Delivery',
            amount: deliveryFee,
            isTotal: false,
          ),

          const SizedBox(height: 16),

          // Dotted divider (like cart)
          Row(
            children: [
              for (int i = 0; i < 60; i++)
                Expanded(
                  child: Container(
                    height: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: AppColors.yellowBase.withOpacity(0.5),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(0.5),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Total row
          _buildPriceRow(label: 'Total', amount: total, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildPriceRow({
    required String label,
    required double amount,
    required bool isTotal,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTheme.agSubtitle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.font,
                )
              : AppTheme.agParagraph.copyWith(
                  color: AppColors.font,
                  fontSize: 16,
                ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: isTotal
              ? AppTheme.agSubtitle.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.font,
                )
              : AppTheme.agParagraph.copyWith(
                  color: AppColors.font,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }
}
