import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../../data/models/menu_item_model.dart';
import 'menu_items_list.dart';

class MenuContentSection extends StatelessWidget {
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;
  final String? selectedCategory;
  final List<MenuItemModel> filteredItems;
  final VoidCallback onRetry;
  final VoidCallback onClearSearch;
  final TextEditingController searchController;
  final Function onNavigateToFoodCard;
  final VoidCallback? onSortFilterTap;

  const MenuContentSection({
    super.key,
    required this.searchQuery,
    required this.isLoading,
    this.errorMessage,
    this.selectedCategory,
    required this.filteredItems,
    required this.onRetry,
    required this.onClearSearch,
    required this.searchController,
    required this.onNavigateToFoodCard,
    this.onSortFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 248, // Position to overlap with orange container
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            // Sort By section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Text(
                    'Sort By ',
                    style: TextStyle(
                      fontFamily: 'League Spartan',
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: AppColors.font,
                    ),
                  ),
                  const Text(
                    'Popular',
                    style: TextStyle(
                      fontFamily: 'League Spartan',
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: AppColors.orangeBase,
                    ),
                  ),
                  const Spacer(),
                  // Search results counter
                  if (searchQuery.isNotEmpty) ...[
                    Text(
                      '${filteredItems.length} results',
                      style: const TextStyle(
                        fontFamily: 'League Spartan',
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: AppColors.grey,
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  GestureDetector(
                    onTap:
                        onSortFilterTap ??
                        () {
                          // TODO: Handle sort filter tap
                          print('Sort filter tapped');
                        },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppAssets.searchPostfix,
                        width: 22,
                        height: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Menu content area
            Expanded(
              child: MenuItemsList(
                isLoading: isLoading,
                errorMessage: errorMessage,
                searchQuery: searchQuery,
                selectedCategory: selectedCategory,
                filteredItems: filteredItems,
                onRetry: onRetry,
                onClearSearch: onClearSearch,
                searchController: searchController,
                onNavigateToFoodCard: onNavigateToFoodCard,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
