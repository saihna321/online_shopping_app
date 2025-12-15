import 'package:online_shopping_app/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  /// Нийт үнэ = барааны үнэ * тоо ширхэг
  int get totalPrice => product.price * quantity;

  /// Тоо ширхэг нэмэх
  void increaseQuantity() {
    quantity++;
  }

  /// Тоо ширхэг хасах (0‑оос доош буулгахгүй)
  void decreaseQuantity() {
    if (quantity > 1) {
      quantity--;
    }
  }
}