import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Convert category string from Firestore to Category enum
  /// Handles both English enum names and Mongolian display names
  Category _categoryFromString(String? categoryStr) {
    try {
      if (categoryStr == null || categoryStr.isEmpty) {
        return Category.accessories;
      }

      // Map Mongolian display names to enum values
      final mongolianToEnum = {
        'Гар утас': Category.phone,
        'Таблет': Category.tablet,
        'Лаптоп': Category.laptop,
        'Камер': Category.camera,
        'Дагалдах хэрэгсэл': Category.accessories,
      };

      // Check Mongolian names first
      if (mongolianToEnum.containsKey(categoryStr)) {
        return mongolianToEnum[categoryStr]!;
      }

      // Fall back to enum name matching
      return Category.values.firstWhere(
        (cat) => cat.toString().split('.').last == categoryStr,
        orElse: () => Category.accessories,
      );
    } catch (e) {
      return Category.accessories;
    }
  }

  /// Get all products as a Stream (real-time updates)
  Stream<List<Product>> getProductsStream() {
    return _db.collection('products').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Product(
          id: doc.id,
          name: data['name'] ?? '',
          description: data['description'] ?? '',
          price: (data['price'] ?? 0).toInt(),
          imageUrl: data['imageUrl'] ?? '',
          rating: (data['rating'] ?? 0.0).toDouble(),
          category: _categoryFromString(data['category']),
        );
      }).toList();
    });
  }

  Future<List<Product>> getProducts() async {
    try {
      final snapshot = await _db.collection('products').get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return Product(
          id: doc.id,
          name: data['name'] ?? '',
          description: data['description'] ?? '',
          price: (data['price'] ?? 0).toInt(),
          imageUrl: data['imageUrl'] ?? '',
          rating: (data['rating'] ?? 0.0).toDouble(),
          category: _categoryFromString(data['category']),
        );
      }).toList();
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }
}
