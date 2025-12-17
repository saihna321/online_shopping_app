import 'package:flutter/material.dart';
import 'package:online_shopping_app/screens/cart_screen.dart';
import 'package:online_shopping_app/screens/categories_screen.dart';
import 'package:online_shopping_app/screens/home_screen.dart';
import 'package:online_shopping_app/screens/profile_screen.dart';
import 'package:online_shopping_app/widgets/bottom_bar.dart';

class Shopping extends StatefulWidget {
  const Shopping({super.key});

  @override
  State<Shopping> createState() => _ShoppingState();
}

class _ShoppingState extends State<Shopping> {
  int _selectedIndex = 0;

  final List<Widget> widgetOptions = const [
    HomeScreen(),
    CategoriesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F2125),

      body: IndexedStack(index: _selectedIndex, children: widgetOptions),

      bottomNavigationBar: BottomBar(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
