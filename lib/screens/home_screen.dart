import 'package:flutter/material.dart';
import 'package:online_shopping_app/widgets/ProductCard.dart';
import 'package:online_shopping_app/widgets/ontsloh.dart';
import 'package:online_shopping_app/widgets/product_grid.dart';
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
          actions: const [
            Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Badge(smallSize: 8, child: Icon(Icons.shopping_bag)),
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
            ProductGrid(),
            SizedBox(height: 20),
            ProductGrid(),
          ],
        ),
      ),
    );
  }
}
