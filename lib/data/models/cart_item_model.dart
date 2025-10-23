class CartItemModel {
  final int itemID;
  final String itemName;
  final String itemDescription;
  final double itemPrice;
  final String restaurantName;
  final int restaurantID;
  final String imageUrl;
  int quantity;

  CartItemModel({
    required this.itemID,
    required this.itemName,
    required this.itemDescription,
    required this.itemPrice,
    required this.restaurantName,
    required this.restaurantID,
    required this.imageUrl,
    this.quantity = 1,
  });

  // Create from MenuItemModel
  factory CartItemModel.fromMenuItem(dynamic menuItem, {int quantity = 1}) {
    return CartItemModel(
      itemID: menuItem.itemID,
      itemName: menuItem.itemName,
      itemDescription: menuItem.itemDescription,
      itemPrice: menuItem.itemPrice,
      restaurantName: menuItem.restaurantName,
      restaurantID: menuItem.restaurantID,
      imageUrl: menuItem.imageUrl,
      quantity: quantity,
    );
  }

  double get totalPrice => itemPrice * quantity;

  CartItemModel copyWith({
    int? itemID,
    String? itemName,
    String? itemDescription,
    double? itemPrice,
    String? restaurantName,
    int? restaurantID,
    String? imageUrl,
    int? quantity,
  }) {
    return CartItemModel(
      itemID: itemID ?? this.itemID,
      itemName: itemName ?? this.itemName,
      itemDescription: itemDescription ?? this.itemDescription,
      itemPrice: itemPrice ?? this.itemPrice,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantID: restaurantID ?? this.restaurantID,
      imageUrl: imageUrl ?? this.imageUrl,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemID': itemID,
      'itemName': itemName,
      'itemDescription': itemDescription,
      'itemPrice': itemPrice,
      'restaurantName': restaurantName,
      'restaurantID': restaurantID,
      'imageUrl': imageUrl,
      'quantity': quantity,
    };
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      itemID: json['itemID'] ?? 0,
      itemName: json['itemName'] ?? '',
      itemDescription: json['itemDescription'] ?? '',
      itemPrice: (json['itemPrice'] ?? 0.0).toDouble(),
      restaurantName: json['restaurantName'] ?? '',
      restaurantID: json['restaurantID'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      quantity: json['quantity'] ?? 1,
    );
  }
}
