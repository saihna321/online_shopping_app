import 'package:flutter/material.dart';
import 'package:online_shopping_app/widgets/ProductCard.dart';
import 'package:online_shopping_app/widgets/ontsloh.dart';
import 'package:online_shopping_app/widgets/product_grid.dart';
import 'package:online_shopping_app/screens/cart_screen.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping_app/services/cart_service.dart';
import '../data/dummy_products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          elevation: 0,
          title: Padding(
            padding: const EdgeInsetsDirectional.only(top: 20, bottom: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.shopify_sharp),
                    SizedBox(width: 8),
                    Text(
                      "Avdar.mn",
                      style: TextStyle(fontSize: 20, fontFamily: 'Montserrat'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                const Text(
                  "Хүссэн бараагаа захиал...",
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Consumer<CartService>(
                builder: (context, cartService, _) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                    child: Badge(
                      label: Text(
                        cartService.itemCount.toString(),
                        style: const TextStyle(fontSize: 12),
                      ),
                      isLabelVisible: cartService.itemCount > 0,
                      child: const Icon(Icons.shopping_bag),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OntslohBaraa(),
            const SizedBox(height: 20),
            Text(
              "Эрэлттэй бараанууд",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            ProductGrid(useFirestore: true),
          ],
        ),
      ),
    );
  }
}
