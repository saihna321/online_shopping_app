enum Category { phone, tablet, laptop, camera, accessories }

extension CategoryExtension on Category {
  String get displayName {
    switch (this) {
      case Category.phone:
        return 'Гар утас';
      case Category.tablet:
        return 'Таблет';
      case Category.laptop:
        return 'Лаптоп';
      case Category.camera:
        return 'Камер';
      case Category.accessories:
        return 'Дагалдах хэрэгсэл';
    }
  }
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final Category category;
  final bool isFeatured;
  final double rating;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isFeatured = false,
    this.rating = 0,
    this.stock = 0,
  });
}
