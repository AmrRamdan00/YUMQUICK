import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class ShippingAddressSection extends StatelessWidget {
  final TextEditingController addressController;
  final VoidCallback? onEditPressed;

  const ShippingAddressSection({
    super.key,
    required this.addressController,
    this.onEditPressed,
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
              'Shipping Address',
              style: AppTheme.agSubtitle.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.font,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onEditPressed ?? () => _showAddressEditDialog(context),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.yellow2,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.edit,
                  size: 16,
                  color: AppColors.orangeBase,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Address display field
        Container(
          width: double.infinity,
          height: 37,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.yellow2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.yellowBase.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            addressController.text.isNotEmpty
                ? addressController.text
                : 'Enter your delivery address',
            style: AppTheme.agParagraph.copyWith(
              fontSize: 14,
              color: addressController.text.isNotEmpty
                  ? AppColors.font
                  : AppColors.grey,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  void _showAddressEditDialog(BuildContext context) {
    final TextEditingController editController = TextEditingController(
      text: addressController.text,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Edit Address',
          style: AppTheme.agSubtitle.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.font,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: editController,
              decoration: const InputDecoration(
                hintText: 'Enter your delivery address',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              textInputAction: TextInputAction.done,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: AppTheme.agParagraph.copyWith(color: AppColors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              addressController.text = editController.text;
              Navigator.of(context).pop();
              // Trigger rebuild if this widget is in a StatefulWidget
              if (context.mounted) {
                (context as Element).markNeedsBuild();
              }
            },
            style: AppTheme.primaryButtonStyle,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
