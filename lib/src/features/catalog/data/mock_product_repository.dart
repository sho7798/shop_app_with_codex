import '../domain/product.dart';
import 'product_repository.dart';

class MockProductRepository implements ProductRepository {
  MockProductRepository()
      : _products = const [
          Product(
            id: 'p-1001',
            name: 'Urban Runner Sneakers',
            description:
                'Lightweight everyday sneakers with breathable mesh and responsive cushioning.',
            price: 79.99,
            category: 'Shoes',
            rating: 4.8,
          ),
          Product(
            id: 'p-1002',
            name: 'Minimal Leather Backpack',
            description:
                'A compact backpack designed for commuting, travel, and daily essentials.',
            price: 109.00,
            category: 'Bags',
            rating: 4.7,
          ),
          Product(
            id: 'p-1003',
            name: 'Smart Noise Headphones',
            description:
                'Wireless over-ear headphones with active noise cancellation and 40-hour battery life.',
            price: 149.50,
            category: 'Audio',
            rating: 4.9,
          ),
          Product(
            id: 'p-1004',
            name: 'Everyday Cotton Shirt',
            description:
                'Soft breathable cotton shirt with a relaxed fit for daily wear.',
            price: 34.00,
            category: 'Apparel',
            rating: 4.6,
          ),
        ];

  final List<Product> _products;

  @override
  Future<List<Product>> fetchFeaturedProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _products;
  }

  @override
  Future<Product> fetchProductById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _products.firstWhere((product) => product.id == id);
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return _products;
    }

    return _products
        .where((product) =>
            product.name.toLowerCase().contains(normalized) ||
            product.category.toLowerCase().contains(normalized))
        .toList(growable: false);
  }
}
