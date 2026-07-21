import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../cart/domain/cart_item.dart';
import '../domain/order_summary.dart';

class OrdersController extends Notifier<List<OrderSummary>> {
  @override
  List<OrderSummary> build() {
    return const [];
  }

  void addOrder({
    required List<CartItem> items,
    required double total,
  }) {
    final order = OrderSummary(
      id: 'ord-${DateTime.now().millisecondsSinceEpoch}',
      items: items,
      total: total,
      createdAt: DateTime.now(),
    );
    state = [order, ...state];
  }
}

final ordersControllerProvider =
    NotifierProvider<OrdersController, List<OrderSummary>>(OrdersController.new);
