import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../data/models/menu_item_model.dart';
import '../../../../../data/services/category_filter_service.dart';
import 'menu_item_card.dart';

class MenuItemsList extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final String searchQuery;
  final String? selectedCategory;
  final List<MenuItemModel> filteredItems;
  final VoidCallback onRetry;
  final VoidCallback onClearSearch;
  final TextEditingController searchController;
  final Function onNavigateToFoodCard;

  const MenuItemsList({
    super.key,
    required this.isLoading,
    this.errorMessage,
    required this.searchQuery,
    this.selectedCategory,
    required this.filteredItems,
    required this.onRetry,
    required this.onClearSearch,
    required this.searchController,
    required this.onNavigateToFoodCard,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.orangeBase),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppColors.grey),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(fontSize: 16, color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orangeBase,
                foregroundColor: AppColors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (filteredItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              searchQuery.isNotEmpty ? Icons.search_off : Icons.restaurant_menu,
              size: 64,
              color: AppColors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              searchQuery.isNotEmpty
                  ? 'No items found for "$searchQuery"'
                  : selectedCategory != null
                  ? 'No ${CategoryFilterService.getCategoryDisplayName(selectedCategory!)} items available'
                  : 'No menu items available',
              style: const TextStyle(fontSize: 16, color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
            if (searchQuery.isNotEmpty) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: onClearSearch,
                child: const Text(
                  'Clear search',
                  style: TextStyle(color: AppColors.orangeBase),
                ),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 100), // Space for navigation bar
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        final item = filteredItems[index];
        return MenuItemCard(
          item: item,
          onTap: () {
            onNavigateToFoodCard(item);
          },
        );
      },
    );
  }
}
