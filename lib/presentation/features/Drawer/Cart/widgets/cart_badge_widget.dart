import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/services/cart_service.dart';

class CartBadgeWidget extends StatefulWidget {
  final VoidCallback? onTap;
  final double iconWidth;
  final double iconHeight;

  const CartBadgeWidget({
    super.key,
    this.onTap,
    this.iconWidth = 34,
    this.iconHeight = 34,
  });

  @override
  State<CartBadgeWidget> createState() => _CartBadgeWidgetState();
}

class _CartBadgeWidgetState extends State<CartBadgeWidget> {
  final CartService _cartService = CartService();
  int _itemCount = 0;

  @override
  void initState() {
    super.initState();
    // Initialize with current cart count
    _itemCount = _cartService.cart.totalQuantity;

    // Listen to cart changes
    _cartService.cartStream.listen((cart) {
      if (mounted) {
        setState(() {
          _itemCount = cart.totalQuantity;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Stack(
        children: [
          // Cart Icon
          SvgPicture.asset(
            AppAssets.cartIcon,
            width: widget.iconWidth,
            height: widget.iconHeight,
          ),
          // Badge with count
          if (_itemCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.orangeBase,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.white, width: 1),
                ),
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                child: Text(
                  _itemCount > 99 ? '99+' : _itemCount.toString(),
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
