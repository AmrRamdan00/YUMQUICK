import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import 'food_categories.dart';

class MenuOrangeSection extends StatelessWidget {
  final Function(String) onCategorySelected;
  final String? selectedCategory;

  const MenuOrangeSection({
    super.key,
    required this.onCategorySelected,
    this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 130, // Position below the yellow header
      left: 0,
      right: 0,
      height: 140, // Height of the orange container
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.orangeBase,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: FoodCategories(
          onCategorySelected: onCategorySelected,
          selectedCategory: selectedCategory,
        ),
      ),
    );
  }
}
