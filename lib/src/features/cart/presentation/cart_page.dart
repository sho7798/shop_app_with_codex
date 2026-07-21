import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'cart_controller.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartControllerProvider);
    final controller = ref.read(cartControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? Center(
              child: Text(
                'Your cart is empty.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final item in cart) ...[
                  Card(
                    child: ListTile(
                      title: Text(item.product.name),
                      subtitle: Text(
                        '${item.quantity} x \$${item.product.price.toStringAsFixed(2)}',
                      ),
                      trailing: Text('\$${item.lineTotal.toStringAsFixed(2)}'),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 8),
                Text(
                  'Subtotal: \$${controller.subtotal.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.push('/cart/checkout'),
                  child: const Text('Proceed to checkout'),
                ),
              ],
            ),
    );
  }
}
