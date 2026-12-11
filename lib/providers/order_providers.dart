import 'package:flutter/material.dart';
import '../models/product.dart';

class Order {
  final String id;
  final List<Product> products;
  final double total;
  final DateTime date;
  final String address;

  Order({required this.id, required this.products, required this.total, required this.date, required this.address});
}

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => [..._orders];

  void addOrder(List<Product> cartProducts, double total, String address) {
    _orders.insert(0, Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      products: List.from(cartProducts),
      total: total,
      date: DateTime.now(),
      address: address,
    ));
    notifyListeners();
  }
}