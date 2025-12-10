import 'package:flutter/material.dart';
import 'package:online_shopping_app/widgets/filter.dart';
import 'package:online_shopping_app/widgets/product_grid.dart';
import 'package:online_shopping_app/widgets/search_bar.dart' as custom_widgets;
import '../data/dummy_products.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filter products based on search query
    final filteredProducts = dummyProducts
        .where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // SearchBar at the top instead of AppBar
              custom_widgets.SearchBar(
                controller: _searchController,
                hintText: 'Хүссэн бараагаа хай...',
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                onClear: () {
                  _searchController.clear();
                  setState(() {
                    _searchQuery = '';
                  });
                },
              ),

              const SizedBox(height: 20),

              // Category horizontal filter
              CategoryFilter(
                onSelected: (category) {
                  print('Selected category: $category');
                  // TODO: filter products by category
                },
              ),

              // Make the rest scrollable
              Expanded(
                child: ListView(
                  children: [
                    // First repeated section
                    const Text(
                      "Гар утас",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ProductGrid(),

                    const SizedBox(height: 20),

                    Divider(color: Colors.white24, thickness: 1),
                    const SizedBox(height: 20),
                    // Second repeated section
                    const Text(
                      "Таблет",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ProductGrid(),

                    const SizedBox(height: 20),
                    Divider(color: Colors.white24, thickness: 1),
                    const SizedBox(height: 20),
                    // Third repeated section
                    const Text(
                      "LapTop",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ProductGrid(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
