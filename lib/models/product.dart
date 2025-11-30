class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> categories;
  final bool isFeatured;
  final double rating;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.categories = const [],
    this.isFeatured = false,
    this.rating = 0,
    this.stock = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    price: json['price'].toDouble(),
    imageUrl: json['imageUrl'],
    categories: List<String>.from(json['categories'] ?? []),
    isFeatured: json['isFeatured'] ?? false,
    rating: (json['rating'] ?? 0).toDouble(),
    stock: json['stock'] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'imageUrl': imageUrl,
    'categories': categories,
    'isFeatured': isFeatured,
    'rating': rating,
    'stock': stock,
  };
}
