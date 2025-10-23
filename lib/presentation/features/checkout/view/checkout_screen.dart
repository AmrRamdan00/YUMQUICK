import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/main_navigation/main_navigation_screen.dart';
import '../../../widgets/app_navigation_bar.dart';
import '../../../../data/services/cart_service.dart';
import '../../../../data/models/cart_model.dart';
import '../widgets/checkout_header.dart';
import '../widgets/shipping_address_section.dart';
import '../widgets/order_summary_section.dart';
import '../widgets/price_breakdown_section.dart';
import '../widgets/place_order_button.dart';
import 'order_Comfirmed_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CartService _cartService = CartService();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize with a default address or load from user preferences
    _addressController.text = "778 Locust View Drive Oaklanda, CA";
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    // TODO: Implement order placement logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order placed successfully!'),
        backgroundColor: AppColors.success,
      ),
    );

    // Clear cart after successful order
    _cartService.clearCart();

    // Navigate to order confirmed screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const OrderConfirmedScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      body: StreamBuilder(
        stream: _cartService.cartStream,
        builder: (context, snapshot) {
          final cart = _cartService.cart;

          if (cart.isEmpty) {
            return _buildEmptyCartView();
          }

          return Column(
            children: [
              // Header
              CheckoutHeader(onBackPressed: () => Navigator.of(context).pop()),

              // Main content with white container
              Expanded(
                child: Transform.translate(
                  offset: const Offset(0, 20),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(22),
                        topRight: Radius.circular(22),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Scrollable content
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Shipping Address Section
                                ShippingAddressSection(
                                  addressController: _addressController,
                                ),

                                const SizedBox(height: 24),

                                // Order Summary Section
                                OrderSummarySection(
                                  cartItems: cart.items,
                                  onEditPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  onItemRemoved: (itemID) {
                                    _cartService.removeItem(itemID);
                                  },
                                  onQuantityChanged: (itemID, newQuantity) {
                                    _cartService.updateQuantity(
                                      itemID,
                                      newQuantity,
                                    );
                                  },
                                ),

                                const SizedBox(height: 24),

                                // Price Breakdown Section
                                PriceBreakdownSection(
                                  subtotal: cart.subtotal,
                                  taxAmount: cart.taxAmount,
                                  deliveryFee: CartModel.deliveryFee,
                                  total: cart.total,
                                ),

                                const SizedBox(height: 20),

                                // Place order button inside body
                                PlaceOrderButton(
                                  total: cart.total,
                                  onPressed: _placeOrder,
                                ),

                                const SizedBox(height: 24),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Removed fixed bottom button
            ],
          );
        },
      ),
      bottomNavigationBar: AppNavigationBar(
        currentIndex: 3, // Orders tab highlighted while checking out
        onTap: (index) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const MainNavigationScreen(),
              settings: RouteSettings(arguments: {'initialTab': index}),
            ),
            (route) => false,
          );
        },
      ),
    );
  }

  Widget _buildEmptyCartView() {
    return Column(
      children: [
        // Header
        CheckoutHeader(onBackPressed: () => Navigator.of(context).pop()),

        // Main content with white container
        Expanded(
          child: Transform.translate(
            offset: const Offset(0, 20),
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        size: 80,
                        color: AppColors.grey,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Your cart is empty',
                        style: AppTheme.agTitle.copyWith(color: AppColors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add some items to your cart to proceed with checkout',
                        style: AppTheme.agParagraph.copyWith(
                          color: AppColors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: AppTheme.primaryButtonStyle,
                        child: const Text('Continue Shopping'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
