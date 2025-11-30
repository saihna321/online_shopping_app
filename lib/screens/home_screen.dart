import 'package:flutter/material.dart';
import 'package:online_shopping_app/widgets/ontsloh.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          // backgroundColor: Color(0xFF1F2125),
          // foregroundColor: Colors.white,
          elevation: 0,
          // shadowColor: Colors.black.withOpacity(0.3),
          title: Padding(
            padding: const EdgeInsetsDirectional.only(top: 20, bottom: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shopify_sharp),
                    SizedBox(width: 8),
                    Text(
                      "Avdar.mn",
                      style: TextStyle(fontSize: 20, fontFamily: 'Montserrat'),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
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
          actions: [Icon(Icons.shopping_bag)],
        ),
      ),

      body: Column(children: [SizedBox(height: 20), OntslohBaraa()]),
    );
  }
}
