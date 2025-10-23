import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/services/cart_service.dart';
import '../../../checkout/view/checkout_screen.dart';
import 'cart_header_widget.dart';
import 'cart_empty_state_widget.dart';
import 'cart_filled_state_widget.dart';

class CartDrawerContent extends StatefulWidget {
  const CartDrawerContent({super.key});

  @override
  State<CartDrawerContent> createState() => _CartDrawerContentState();
}

class _CartDrawerContentState extends State<CartDrawerContent> {
  final CartService _cartService = CartService();

  @override
  Widget build(BuildContext context) {
    final cart = _cartService.cart;

    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      height: MediaQuery.of(context).size.height,
      decoration: const BoxDecoration(
        color: AppColors.orangeBase,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(80),
          bottomLeft: Radius.circular(80),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            const CartHeaderWidget(),

            // Content
            Expanded(
              child: cart.isEmpty
                  ? const CartEmptyStateWidget()
                  : CartFilledStateWidget(
                      cart: cart,
                      onIncrement: (itemID) {
                        setState(() {
                          _cartService.incrementQuantity(itemID);
                        });
                      },
                      onDecrement: (itemID) {
                        setState(() {
                          _cartService.decrementQuantity(itemID);
                        });
                      },
                      onRemove: (itemID) {
                        setState(() {
                          _cartService.removeItem(itemID);
                        });
                      },
                      onCheckout: _handleCheckout,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleCheckout() {
    // Close the cart drawer first
    Navigator.of(context).pop();

    // Navigate to checkout screen
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CheckoutScreen()));
  }
}
