import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final Map<String, Product> _items = {};
  final Map<String, int> _quantities = {};

  // CartScreen ke liye
  List<Product> get cartProducts => _items.values.toList();
  Map<String, Product> get items => {..._items};
  int get itemCount => _items.length;

  int getQuantity(String productId) {
    return _quantities[productId] ?? 1;
  }

  double get totalPrice {
    double total = 0.0;
    _items.forEach((key, product) {
      int qty = _quantities[key] ?? 1;
      total += product.price * qty;
    });
    return total;
  }

  double get totalAmount => totalPrice;
  List<Product> get cartItems => cartProducts;

  void addItem(Product product) {
    String id = product.id.toString();
    if (_items.containsKey(id)) {
      _quantities[id] = (_quantities[id] ?? 1) + 1;
    } else {
      _items[id] = product;
      _quantities[id] = 1;
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    _quantities.remove(productId);
    notifyListeners();
  }

  void increaseQuantity(String productId) {
    _quantities[productId] = (_quantities[productId] ?? 1) + 1;
    notifyListeners();
  }

  void decreaseQuantity(String productId) {
    int current = _quantities[productId] ?? 1;
    if (current > 1) {
      _quantities[productId] = current - 1;
    } else {
      removeItem(productId);
      return;
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _quantities.clear();
    notifyListeners();
  }

  void clear() {
    clearCart();
  }
}