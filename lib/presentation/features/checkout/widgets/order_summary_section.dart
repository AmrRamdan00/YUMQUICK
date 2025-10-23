import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/models/cart_item_model.dart';

class OrderSummarySection extends StatelessWidget {
  final List<CartItemModel> cartItems;
  final VoidCallback? onEditPressed;
  final Function(int itemID) onItemRemoved;
  final Function(int itemID, int newQuantity) onQuantityChanged;

  const OrderSummarySection({
    super.key,
    required this.cartItems,
    this.onEditPressed,
    required this.onItemRemoved,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title with edit button
        Row(
          children: [
            Text(
              'Order Summary',
              style: AppTheme.agSubtitle.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.font,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onEditPressed,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.yellow2,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Edit',
                  style: AppTheme.agParagraph.copyWith(
                    color: AppColors.orangeBase,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
        Divider(
          color: AppColors.yellowBase.withOpacity(0.35),
          thickness: 1,
          height: 1,
        ),
        const SizedBox(height: 18),

        // Order items list
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: cartItems.length,
          separatorBuilder: (context, index) => Column(
            children: [
              const SizedBox(height: 16),
              Divider(
                color: AppColors.yellowBase.withOpacity(0.25),
                thickness: 1,
                height: 1,
              ),
              const SizedBox(height: 16),
            ],
          ),
          itemBuilder: (context, index) {
            final item = cartItems[index];
            return _buildOrderItem(item);
          },
        ),
      ],
    );
  }

  Widget _buildOrderItem(CartItemModel item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Item image (clipped only, no container background)
              SizedBox(
                width: 71.6,
                height: 108,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: item.imageUrl.isEmpty
                      ? Container(
                          color: AppColors.grey.withOpacity(0.3),
                          child: const Icon(
                            Icons.fastfood,
                            color: AppColors.grey,
                            size: 30,
                          ),
                        )
                      : Image.network(
                          item.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.grey.withOpacity(0.3),
                              child: const Icon(
                                Icons.fastfood,
                                color: AppColors.grey,
                                size: 30,
                              ),
                            );
                          },
                        ),
                ),
              ),

              const SizedBox(width: 12),

              // Item details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName,
                      style: AppTheme.agParagraph.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.font,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getOrderTime(),
                      style: AppTheme.agParagraph.copyWith(
                        fontSize: 14,
                        color: AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Small cancel button under time
                    GestureDetector(
                      onTap: () => _showCancelOrderDialog(item),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.yellow2,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Cancel Order',
                          style: AppTheme.agParagraph.copyWith(
                            color: AppColors.orangeBase,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Price and remove button
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () => onItemRemoved(item.itemID),
                    child: const Icon(
                      Icons.delete_outline,
                      color: AppColors.orangeBase,
                      size: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${item.totalPrice.toStringAsFixed(2)}',
                    style: AppTheme.agParagraph.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.orangeBase,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.quantity} item${item.quantity > 1 ? 's' : ''}',
                    style: AppTheme.agParagraph.copyWith(
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Quantity controls under price
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.edit,
                        size: 16,
                        color: AppColors.orangeBase,
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: () =>
                            onQuantityChanged(item.itemID, item.quantity - 1),
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            color: AppColors.orangeBase,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.remove,
                            color: AppColors.white,
                            size: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${item.quantity}',
                        style: AppTheme.agParagraph.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.font,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () =>
                            onQuantityChanged(item.itemID, item.quantity + 1),
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            color: AppColors.orangeBase,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: AppColors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // Removed bottom action row in favor of inline row above
        ],
      ),
    );
  }

  String _getOrderTime() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'pm' : 'am';
    final displayHour = now.hour > 12 ? now.hour - 12 : now.hour;

    return '$day $month, ${displayHour.toString().padLeft(2, '0')}:$minute $period';
  }

  void _showCancelOrderDialog(CartItemModel item) {
    // This would typically be called from a context that has access to showDialog
    // For now, we'll just remove the item directly
    onItemRemoved(item.itemID);
  }
}
