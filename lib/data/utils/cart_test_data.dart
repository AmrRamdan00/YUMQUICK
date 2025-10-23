import '../models/menu_item_model.dart';
import '../services/cart_service.dart';

class CartTestData {
  static void addTestItemsToCart() {
    final cartService = CartService();

    // Clear any existing items
    cartService.clearCart();

    // Add test items
    final testItems = [
      MenuItemModel(
        itemID: 1,
        itemName: 'Strawberry Shake',
        itemDescription: 'Delicious strawberry milkshake with fresh fruit',
        itemPrice: 20.00,
        restaurantName: 'YumQuick Restaurant',
        restaurantID: 1,
        imageUrl: 'https://example.com/strawberry-shake.jpg',
      ),
      MenuItemModel(
        itemID: 2,
        itemName: 'Broccoli Lasagna',
        itemDescription: 'Healthy and tasty broccoli lasagna',
        itemPrice: 12.00,
        restaurantName: 'YumQuick Restaurant',
        restaurantID: 1,
        imageUrl: 'https://example.com/broccoli-lasagna.jpg',
      ),
    ];

    // Add items to cart
    cartService.addItem(testItems[0], quantity: 2);
    cartService.addItem(testItems[1], quantity: 1);
  }

  static void clearTestCart() {
    final cartService = CartService();
    cartService.clearCart();
  }
}
