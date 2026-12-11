import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_providers.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrderProvider>(context).orders;
    return Scaffold(
      appBar: AppBar(title: const Text("My Orders"), centerTitle: true),
      body: orders.isEmpty
          ? const Center(child: Text("No orders yet!", style: TextStyle(fontSize: 18)))
          : ListView.builder(
        itemCount: orders.length,
        itemBuilder: (ctx, i) {
          final order = orders[i];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ExpansionTile(
              title: Text("Order #${order.id.substring(order.id.length - 4)} - \$${order.total.toStringAsFixed(2)}"),
              subtitle: Text("${order.date.day}/${order.date.month}/${order.date.year} - ${order.address}"),
              children: order.products.map((p) => ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(p.image)),
                title: Text(p.title),
                trailing: Text("\$${p.price}"),
              )).toList(),
            ),
          );
        },
      ),
    );
  }
}