import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock_product_repository.dart';
import '../data/product_repository.dart';
import '../domain/product.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return MockProductRepository();
});

final catalogControllerProvider =
    AsyncNotifierProvider<CatalogController, List<Product>>(
  CatalogController.new,
);

final productDetailProvider =
    FutureProvider.family<Product, String>((ref, productId) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchProductById(productId);
});

class CatalogController extends AsyncNotifier<List<Product>> {
  @override
  Future<List<Product>> build() async {
    final repository = ref.watch(productRepositoryProvider);
    return repository.fetchFeaturedProducts();
  }

  Future<void> search(String query) async {
    final repository = ref.read(productRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.searchProducts(query));
  }

  Future<Product> productById(String id) async {
    final repository = ref.read(productRepositoryProvider);
    return repository.fetchProductById(id);
  }
}
