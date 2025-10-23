import 'package:flutter/material.dart';
import 'cart_drawer_content.dart';

class CartDrawerOverlay extends StatelessWidget {
  final VoidCallback? onClose;

  const CartDrawerOverlay({super.key, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: () {
          // Close drawer when tapping on the overlay area
          if (onClose != null) {
            onClose!();
          } else {
            Navigator.pop(context);
          }
        },
        child: Row(
          children: [
            // Overlay area (left side) - tap to close
            Expanded(
              child: Container(
                color: Colors.transparent,
                child: const SizedBox.expand(),
              ),
            ),
            // Drawer content (right side)
            GestureDetector(
              onTap: () {
                // Prevent closing when tapping on drawer content
                // Do nothing - this stops the tap from propagating to the parent
              },
              child: const CartDrawerContent(),
            ),
          ],
        ),
      ),
    );
  }
}
