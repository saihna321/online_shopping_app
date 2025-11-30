import '../models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: 'p1',
    name: 'IPhone 17 Pro Max',
    description: 'Comfortable running shoes',
    price: 3980,
    imageUrl: 'https://picsum.photos/200?random=1',
    rating: 4.5,
    isFeatured: true,
  ),
  Product(
    id: 'p2',
    name: 'Leather Jacket',
    description: 'Stylish and warm',
    price: 120.0,
    imageUrl: 'https://picsum.photos/200?random=2',
    rating: 4.7,
  ),
  Product(
    id: 'p3',
    name: 'Smart Watch',
    description: 'Keep track of your fitness',
    price: 99.99,
    imageUrl: 'https://picsum.photos/200?random=3',
    rating: 4.3,
  ),
  Product(
    id: 'p4',
    name: 'Blue Jeans',
    description: 'Classic casual wear',
    price: 45.0,
    imageUrl: 'https://picsum.photos/200?random=4',
    rating: 4.0,
  ),
  // add more as needed
];
