import 'package:flutter/material.dart';
import '../../../../../data/models/cart_item_model.dart';
import 'cart_item_widget.dart';

class CartItemsListWidget extends StatelessWidget {
  final List<CartItemModel> items;
  final Function(int itemID) onIncrement;
  final Function(int itemID) onDecrement;
  final Function(int itemID) onRemove;

  const CartItemsListWidget({
    super.key,
    required this.items,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (context, index) =>
              const Divider(color: Colors.white, thickness: 1, height: 0),
          itemBuilder: (context, index) {
            final item = items[index];
            return CartItemWidget(
              item: item,
              onIncrement: () => onIncrement(item.itemID),
              onDecrement: () => onDecrement(item.itemID),
              onRemove: () => onRemove(item.itemID),
            );
          },
        ),
      ),
    );
  }
}
