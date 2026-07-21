import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../catalog/domain/product.dart';
import '../domain/cart_item.dart';

class CartController extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return const [];
  }

  void addProduct(Product product) {
    final currentIndex = state.indexWhere((item) => item.product.id == product.id);
    if (currentIndex == -1) {
      state = [
        ...state,
        CartItem(product: product, quantity: 1),
      ];
      return;
    }

    final updated = [...state];
    final current = updated[currentIndex];
    updated[currentIndex] = current.copyWith(quantity: current.quantity + 1);
    state = updated;
  }

  void removeProduct(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void decrementProduct(String productId) {
    final currentIndex = state.indexWhere((item) => item.product.id == productId);
    if (currentIndex == -1) {
      return;
    }

    final updated = [...state];
    final current = updated[currentIndex];
    if (current.quantity <= 1) {
      updated.removeAt(currentIndex);
    } else {
      updated[currentIndex] = current.copyWith(quantity: current.quantity - 1);
    }
    state = updated;
  }

  void clear() {
    state = const [];
  }

  double get subtotal => state.fold<double>(0, (sum, item) => sum + item.lineTotal);
}

final cartControllerProvider =
    NotifierProvider<CartController, List<CartItem>>(CartController.new);
