import 'package:online_shopping_app/models/cart_item.dart';
import 'package:online_shopping_app/models/user.dart';

class Order {
  final String id;
  final User user;
  final List<CartItem> items;
  final double total;
  final DateTime date;
  final String status; // pending, shipped, delivered

  Order({
    required this.id,
    required this.user,
    required this.items,
    required this.total,
    required this.date,
    this.status = 'pending',
  });
}
