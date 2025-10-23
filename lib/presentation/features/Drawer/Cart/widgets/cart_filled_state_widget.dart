import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import 'cart_items_count_widget.dart';
import 'cart_items_list_widget.dart';
import 'cart_summary_widget.dart';
import '../../../../../data/models/cart_model.dart';

class CartFilledStateWidget extends StatelessWidget {
  final CartModel cart;
  final Function(int itemID) onIncrement;
  final Function(int itemID) onDecrement;
  final Function(int itemID) onRemove;
  final VoidCallback onCheckout;

  const CartFilledStateWidget({
    super.key,
    required this.cart,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: const Divider(color: AppColors.yellowBase, thickness: 1),
        ),
        const SizedBox(height: 8),

        // Item count header
        CartItemsCountWidget(totalQuantity: cart.totalQuantity),

        const SizedBox(height: 16),

        // Cart Items List
        CartItemsListWidget(
          items: cart.items,
          onIncrement: onIncrement,
          onDecrement: onDecrement,
          onRemove: onRemove,
        ),

        // Cart Summary
        CartSummaryWidget(cart: cart, onCheckout: onCheckout),
        const SizedBox(height: 16),
      ],
    );
  }
}
