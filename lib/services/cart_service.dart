import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();

  factory CartService() {
    return _instance;
  }

  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  int get totalPrice {
    int total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  /// Add item to cart or increase quantity if already present
  void addItem(CartItem cartItem) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == cartItem.product.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += cartItem.quantity;
    } else {
      _items.add(cartItem);
    }
    notifyListeners();
  }

  /// Remove item from cart by product id
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  /// Clear all items from cart
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
