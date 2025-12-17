import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Order {
  final String id;
  final String userId;
  final String userEmail;
  final List<CartItem> items;
  final int totalPrice;
  final DateTime createdAt;
  final String status; // pending, completed, cancelled

  Order({
    required this.id,
    required this.userId,
    required this.userEmail,
    required this.items,
    required this.totalPrice,
    required this.createdAt,
    this.status = 'pending',
  });
}

class OrderService extends ChangeNotifier {
  static final OrderService _instance = OrderService._internal();

  factory OrderService() {
    return _instance;
  }

  OrderService._internal();

  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  /// Create a new order from cart items
  Future<void> createOrder(List<CartItem> items, int totalPrice) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final order = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: user.uid,
        userEmail: user.email ?? 'Unknown',
        items: items,
        totalPrice: totalPrice,
        createdAt: DateTime.now(),
        status: 'pending',
      );

      _orders.insert(0, order); // Add to top of list
      notifyListeners();
    } catch (e) {
      throw Exception('Error creating order: $e');
    }
  }

  /// Update order status
  void updateOrderStatus(String orderId, String status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index] = Order(
        id: _orders[index].id,
        userId: _orders[index].userId,
        userEmail: _orders[index].userEmail,
        items: _orders[index].items,
        totalPrice: _orders[index].totalPrice,
        createdAt: _orders[index].createdAt,
        status: status,
      );
      notifyListeners();
    }
  }
}
