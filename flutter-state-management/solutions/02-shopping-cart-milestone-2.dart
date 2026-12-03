// Milestone 2 example: data and callback forwarding through nested widgets.
// Copy into a Flutter project's lib/ directory to experiment with the example.
// Adjust the Material import if the Flutter project uses a separate Material UI package.
import 'package:flutter/material.dart';

void main() => runApp(const ShoppingCartDemo());

class ShoppingCartDemo extends StatelessWidget {
  const ShoppingCartDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ShoppingPage());
  }
}

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  int cartCount = 0;

  void _addToCart() {
    setState(() {
      cartCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Column(
        children: [
          ShoppingLayout(
            cartCount: cartCount,
            onAdd: _addToCart,
          ),
        ],
      ),
    );
  }
}

class ShoppingLayout extends StatelessWidget {
  final int cartCount;
  final VoidCallback onAdd;

  const ShoppingLayout({
    super.key,
    required this.cartCount,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShoppingHeader(cartCount: cartCount),
        ProductList(onAdd: onAdd),
      ],
    );
  }
}

class ShoppingHeader extends StatelessWidget {
  final int cartCount;

  const ShoppingHeader({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return CartBadge(cartCount: cartCount);
  }
}

class CartBadge extends StatelessWidget {
  final int cartCount;

  const CartBadge({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Cart items: $cartCount'),
    );
  }
}

class ProductList extends StatelessWidget {
  final VoidCallback onAdd;

  const ProductList({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return AddToCartButton(onAdd: onAdd);
  }
}

class AddToCartButton extends StatelessWidget {
  final VoidCallback onAdd;

  const AddToCartButton({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onAdd,
      child: const Text('Add to Cart'),
    );
  }
}
