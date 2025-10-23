import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../data/models/cart_model.dart';

class CartSummaryWidget extends StatelessWidget {
  final CartModel cart;
  final VoidCallback onCheckout;

  const CartSummaryWidget({
    super.key,
    required this.cart,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // Subtotal
          _buildPriceRow('Subtotal', '\$${cart.subtotal.toStringAsFixed(2)}'),

          const SizedBox(height: 12),

          // Tax and Fees
          _buildPriceRow(
            'Tax and Fees',
            '\$${cart.taxAmount.toStringAsFixed(2)}',
          ),

          const SizedBox(height: 12),

          // Delivery
          _buildPriceRow(
            'Delivery',
            '\$${CartModel.deliveryFee.toStringAsFixed(2)}',
          ),

          const SizedBox(height: 16),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 0),
            child: Row(
              children: [
                for (int i = 0; i < 50; i++)
                  Expanded(
                    child: Container(
                      height: 1,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.all(Radius.circular(0.5)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Total
          _buildPriceRow(
            'Total',
            '\$${cart.total.toStringAsFixed(2)}',
            isTotal: true,
          ),

          const SizedBox(height: 24),

          // Checkout Button
          _buildCheckoutButton(),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTheme.agSubtitle.copyWith(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                )
              : AppTheme.agParagraph.copyWith(
                  color: AppColors.white,
                  fontSize: 16,
                ),
        ),
        Text(
          amount,
          style: isTotal
              ? AppTheme.agSubtitle.copyWith(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                )
              : AppTheme.agParagraph.copyWith(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
        ),
      ],
    );
  }

  Widget _buildCheckoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onCheckout,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellowBase,
          foregroundColor: AppColors.orangeBase,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(
          'Checkout',
          style: AppTheme.agSubtitle.copyWith(
            color: AppColors.orangeBase,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
