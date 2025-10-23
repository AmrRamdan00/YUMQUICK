import 'cart_item_model.dart';

class CartModel {
  final List<CartItemModel> _items = [];
  static const double taxRate = 0.14; // 14% tax
  static const double deliveryFee = 3.0; // $3 delivery fee

  CartModel();

  List<CartItemModel> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get itemCount => _items.length;

  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get taxAmount => subtotal * taxRate;

  double get total => subtotal + taxAmount + deliveryFee;

  void addItem(CartItemModel item) {
    final existingIndex = _items.indexWhere(
      (cartItem) => cartItem.itemID == item.itemID,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += item.quantity;
    } else {
      _items.add(item);
    }
  }

  void removeItem(int itemID) {
    _items.removeWhere((item) => item.itemID == itemID);
  }

  void updateQuantity(int itemID, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemID);
      return;
    }

    final index = _items.indexWhere((item) => item.itemID == itemID);
    if (index >= 0) {
      _items[index].quantity = newQuantity;
    }
  }

  void incrementQuantity(int itemID) {
    final index = _items.indexWhere((item) => item.itemID == itemID);
    if (index >= 0) {
      _items[index].quantity++;
    }
  }

  void decrementQuantity(int itemID) {
    final index = _items.indexWhere((item) => item.itemID == itemID);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        removeItem(itemID);
      }
    }
  }

  void clear() {
    _items.clear();
  }

  CartItemModel? getItem(int itemID) {
    try {
      return _items.firstWhere((item) => item.itemID == itemID);
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return {'items': _items.map((item) => item.toJson()).toList()};
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final cart = CartModel();
    if (json['items'] != null) {
      for (var itemJson in json['items']) {
        cart._items.add(CartItemModel.fromJson(itemJson));
      }
    }
    return cart;
  }
}
