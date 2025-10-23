import 'package:flutter/material.dart';
import '../widgets/cart_drawer_overlay.dart';

class CartDrawer extends StatelessWidget {
  final VoidCallback? onClose;

  const CartDrawer({super.key, this.onClose});

  @override
  Widget build(BuildContext context) {
    return CartDrawerOverlay(onClose: onClose);
  }
}
