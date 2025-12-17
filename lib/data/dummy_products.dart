import '../models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: 'p1',
    name: 'iPhone 17 Pro Max',
    description: 'Latest Apple smartphone with A17 chip',
    price: 3980000,
    imageUrl: 'https://picsum.photos/200?random=1',
    rating: 4.8,
    category: Category.phone,
  ),
  Product(
    id: 'p2',
    name: 'Samsung Galaxy Tab S10',
    description: 'High-performance Android tablet',
    price: 8500000,
    imageUrl: 'https://picsum.photos/200?random=2',
    rating: 4.5,
    category: Category.tablet,
  ),
  Product(
    id: 'p3',
    name: 'Canon EOS R5',
    description: 'Professional mirrorless camera with 8K video',
    price: 38990000,
    imageUrl: 'https://picsum.photos/200?random=3',
    rating: 4.9,
    category: Category.camera,
  ),
  Product(
    id: 'p4',
    name: 'MacBook Pro 16"',
    description: 'Powerful laptop with M2 Max chip',
    price: 42900900,
    imageUrl: 'https://picsum.photos/200?random=4',
    rating: 4.7,
    category: Category.laptop,
  ),
  Product(
    id: 'p5',
    name: 'Wireless Earbuds',
    description: 'Noise-cancelling Bluetooth earbuds',
    price: 1500000,
    imageUrl: 'https://picsum.photos/200?random=5',
    rating: 4.3,
    category: Category.accessories,
  ),
];
