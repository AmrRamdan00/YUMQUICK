import 'dart:async';
import '../models/cart_model.dart';
import '../models/cart_item_model.dart';
import '../models/menu_item_model.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final CartModel _cart = CartModel();
  final StreamController<CartModel> _cartController =
      StreamController<CartModel>.broadcast();

  CartModel get cart => _cart;
  Stream<CartModel> get cartStream => _cartController.stream;

  // Add item to cart
  void addItem(MenuItemModel menuItem, {int quantity = 1}) {
    final cartItem = CartItemModel.fromMenuItem(menuItem, quantity: quantity);
    _cart.addItem(cartItem);
    _notifyCartChanged();
  }

  // Remove item from cart
  void removeItem(int itemID) {
    _cart.removeItem(itemID);
    _notifyCartChanged();
  }

  // Update quantity
  void updateQuantity(int itemID, int newQuantity) {
    _cart.updateQuantity(itemID, newQuantity);
    _notifyCartChanged();
  }

  // Increment quantity
  void incrementQuantity(int itemID) {
    _cart.incrementQuantity(itemID);
    _notifyCartChanged();
  }

  // Decrement quantity
  void decrementQuantity(int itemID) {
    _cart.decrementQuantity(itemID);
    _notifyCartChanged();
  }

  // Clear cart
  void clearCart() {
    _cart.clear();
    _notifyCartChanged();
  }

  // Notify listeners of cart changes
  void _notifyCartChanged() {
    _cartController.add(_cart);
  }

  // Get item quantity in cart
  int getItemQuantity(int itemID) {
    final item = _cart.getItem(itemID);
    return item?.quantity ?? 0;
  }

  // Check if item is in cart
  bool isItemInCart(int itemID) {
    return _cart.getItem(itemID) != null;
  }

  // Dispose the stream controller
  void dispose() {
    _cartController.close();
  }
}
