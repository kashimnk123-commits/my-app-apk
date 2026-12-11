import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_providers.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 350, width: double.infinity, color: Colors.white,
              child: Image.network(p.image, fit: BoxFit.contain),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("\$${p.price}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
                  const SizedBox(height: 12),
                  const Text("Description:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(p.description, style: const TextStyle(fontSize: 15, color: Colors.black54, height: 1.5)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Text("Quantity: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      IconButton(onPressed: () { if (qty > 1) setState(() => qty--); }, icon: const Icon(Icons.remove_circle, color: Colors.red)),
                      Text("$qty", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      IconButton(onPressed: () => setState(() => qty++), icon: const Icon(Icons.add_circle, color: Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity, height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final cart = Provider.of<CartProvider>(context, listen: false);
                        for (int i = 0; i < qty; i++) { cart.addItem(p); }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${p.title} Added to Cart!")),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: Text("Add to Cart - \$${(p.price * qty).toStringAsFixed(2)}", style: const TextStyle(fontSize: 17)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}