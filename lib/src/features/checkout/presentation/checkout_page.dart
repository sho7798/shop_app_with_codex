import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../cart/presentation/cart_controller.dart';
import '../../orders/presentation/orders_controller.dart';

class CheckoutPage extends ConsumerWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartControllerProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    final ordersController = ref.read(ordersControllerProvider.notifier);

    final subtotal = cartController.subtotal;
    final shipping = cart.isEmpty ? 0.0 : 8.0;
    final total = subtotal + shipping;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Order summary', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          for (final item in cart) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.product.name),
              subtitle: Text('Qty ${item.quantity}'),
              trailing: Text('\$${item.lineTotal.toStringAsFixed(2)}'),
            ),
          ],
          const Divider(height: 32),
          _AmountRow(label: 'Subtotal', value: subtotal),
          _AmountRow(label: 'Shipping', value: shipping),
          _AmountRow(label: 'Total', value: total, isEmphasized: true),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: cart.isEmpty
                ? null
                : () {
                    ordersController.addOrder(items: cart, total: total);
                    cartController.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Order placed')),
                    );
                    context.go('/orders');
                  },
            child: const Text('Place order'),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
  });

  final String label;
  final double value;
  final bool isEmphasized;

  @override
  Widget build(BuildContext context) {
    final style = isEmphasized
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.titleMedium;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('\$${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
