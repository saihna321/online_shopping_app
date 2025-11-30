import 'package:flutter/material.dart';
import 'package:online_shopping_app/data/dummy_products.dart';
import 'package:online_shopping_app/screens/product_detail.dart';
import 'package:online_shopping_app/widgets/ProductCard.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ProductCard(
            product: dummyProducts[0],
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ProductDetailsScreen(product: dummyProducts[0]),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ProductCard(
            product: dummyProducts[1],
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ProductDetailsScreen(product: dummyProducts[1]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
