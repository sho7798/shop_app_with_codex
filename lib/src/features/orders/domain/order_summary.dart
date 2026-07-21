import '../../cart/domain/cart_item.dart';

class OrderSummary {
  const OrderSummary({
    required this.id,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  final String id;
  final List<CartItem> items;
  final double total;
  final DateTime createdAt;
}
