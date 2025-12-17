import 'package:flutter/material.dart';
import 'package:online_shopping_app/data/dummy_products.dart';
import 'package:online_shopping_app/models/product.dart';
import 'package:online_shopping_app/screens/product_detail.dart';
import 'package:online_shopping_app/widgets/ProductCard.dart';
import 'package:online_shopping_app/services/product_service.dart';

class ProductGrid extends StatelessWidget {
  final List<Product>? products;
  final bool useFirestore;

  const ProductGrid({super.key, this.products, this.useFirestore = false});

  @override
  Widget build(BuildContext context) {
    // If useFirestore is true, use StreamBuilder to fetch from Firestore
    if (useFirestore) {
      return StreamBuilder<List<Product>>(
        stream: ProductService().getProductsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final list = snapshot.data ?? [];
          if (list.isEmpty) {
            return const Center(child: Text('No products available'));
          }

          return _buildGrid(context, list);
        },
      );
    }

    // Otherwise, use the provided products or dummy data
    final list = products ?? dummyProducts;

    if (list.isEmpty) {
      return const Center(child: Text('No products available'));
    }

    return _buildGrid(context, list);
  }

  Widget _buildGrid(BuildContext context, List<Product> list) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.7,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final product = list[index];
        return ProductCard(
          product: product,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailsScreen(product: product),
              ),
            );
          },
        );
      },
    );
  }
}
