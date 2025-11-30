import 'package:flutter/material.dart';
import 'package:online_shopping_app/widgets/ProductCard.dart';
import 'package:online_shopping_app/widgets/ontsloh.dart';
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
          actions: const [Icon(Icons.shopping_bag)],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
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
            Row(
              children: [
                Expanded(
                  child: ProductCard(
                    product: dummyProducts[0],
                    onPressed: () {
                      print('Tapped ${dummyProducts[0].name}');
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ProductCard(
                    product: dummyProducts[1],
                    onPressed: () {
                      print('Tapped ${dummyProducts[1].name}');
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ProductCard(
                    product: dummyProducts[0],
                    onPressed: () {
                      print('Tapped ${dummyProducts[0].name}');
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ProductCard(
                    product: dummyProducts[1],
                    onPressed: () {
                      print('Tapped ${dummyProducts[1].name}');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
