import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';
import '../models/order.dart';

class AdminService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Check if current user is admin
  Future<bool> isAdmin() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Quick override: specific email is always admin (useful for testing)
      final email = user.email?.toLowerCase();
      if (email == 'admin@gmail.com') return true;

      final doc = await _db.collection('users').doc(user.uid).get();
      if (!doc.exists) return false;
      final data = doc.data();
      return (data != null && data['isAdmin'] == true);
    } catch (e) {
      return false;
    }
  }

  // Add new product
  Future<void> addProduct({
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required String category,
    double rating = 4.0,
  }) async {
    try {
      await _db.collection('products').add({
        'name': name,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'category': category,
        'rating': rating,
        'createdAt': DateTime.now(),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Fetch all orders from Firestore
  Future<List<Map<String, dynamic>>> getOrders() async {
    try {
      final snapshot = await _db
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((doc) => {'id': doc.id, ...doc.data()}).toList();
    } catch (e) {
      return [];
    }
  }

  // Fetch all products
  Future<List<Product>> getProducts() async {
    try {
      final snapshot = await _db.collection('products').get();
      return snapshot.docs.map((doc) {
        // Convert string category to enum
        final categoryStr = doc['category'] ?? 'Гар утас';
        Category categoryEnum = Category.phone;
        for (var cat in Category.values) {
          if (cat.displayName == categoryStr) {
            categoryEnum = cat;
            break;
          }
        }

        return Product(
          id: doc.id,
          name: doc['name'] ?? '',
          description: doc['description'] ?? '',
          price: (doc['price'] ?? 0.0).toInt(),
          imageUrl: doc['imageUrl'] ?? '',
          category: categoryEnum,
          rating: (doc['rating'] ?? 4.0).toDouble(),
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }
}
