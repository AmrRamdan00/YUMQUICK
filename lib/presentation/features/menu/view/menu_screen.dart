import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/menu_item_model.dart';
import '../../../../data/repository/restaurant_repository.dart';
import '../../../../data/services/category_filter_service.dart';
import '../../../../data/services/search_service.dart';
import '../widgets/main_menu_widgets/menu_screen_header.dart';
import '../widgets/main_menu_widgets/menu_orange_section.dart';
import '../widgets/main_menu_widgets/menu_content_section.dart';
import 'food_card_screen.dart';

class MenuScreen extends StatefulWidget {
  final String? selectedCategory;

  const MenuScreen({super.key, this.selectedCategory});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchController = TextEditingController();
  final RestaurantRepository _repository = RestaurantRepository();
  String? _selectedCategory;
  List<MenuItemModel> _menuItems = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Initialize with selected category if provided, default to 'snacks'
    _selectedCategory = widget.selectedCategory ?? 'snacks';
    print(
      'MenuScreen initState - received category: ${widget.selectedCategory}, using: $_selectedCategory',
    );
    _loadMenuItems();
  }

  Future<void> _loadMenuItems() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final items = await _repository.getAllItems();
      setState(() {
        _menuItems = items;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load menu items: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Drawer methods now handled by DrawerService

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
    print('Search query: $value');
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
    print('Category selected: $category');
  }

  List<MenuItemModel> _getFilteredItems() {
    List<MenuItemModel> filteredItems = _menuItems;

    // Apply category filter first
    if (_selectedCategory != null) {
      filteredItems = CategoryFilterService.filterByCategory(
        filteredItems,
        _selectedCategory,
      );
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filteredItems = SearchService.searchItems(filteredItems, _searchQuery);
    }

    return filteredItems;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // Header at the top
          MenuScreenHeader(
            searchController: _searchController,
            onSearchChanged: _onSearchChanged,
          ),
          // Orange container positioned below header
          MenuOrangeSection(
            onCategorySelected: _onCategorySelected,
            selectedCategory: _selectedCategory,
          ),
          // White background positioned in front of orange container
          MenuContentSection(
            searchQuery: _searchQuery,
            isLoading: _isLoading,
            errorMessage: _errorMessage,
            selectedCategory: _selectedCategory,
            filteredItems: _getFilteredItems(),
            onRetry: _loadMenuItems,
            onClearSearch: () {
              setState(() {
                _searchQuery = '';
                _searchController.clear();
              });
            },
            searchController: _searchController,
            onNavigateToFoodCard: (item) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => FoodCardScreen(
                    item: item,
                    categoryId: _selectedCategory ?? 'meal',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
