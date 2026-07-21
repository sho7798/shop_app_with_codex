import '../domain/product.dart';

abstract class ProductRepository {
  Future<List<Product>> fetchFeaturedProducts();
  Future<Product> fetchProductById(String id);
  Future<List<Product>> searchProducts(String query);
}
