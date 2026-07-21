import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'orders_controller.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: orders.isEmpty
          ? Center(
              child: Text(
                'No orders yet.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final order = orders[index];
                  return Card(
                    child: ListTile(
                      title: Text(order.id),
                      subtitle: Text('${order.items.length} items'),
                      trailing: Text('\$${order.total.toStringAsFixed(2)}'),
                    ),
                  );
                },
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemCount: orders.length,
            ),
    );
  }
}
