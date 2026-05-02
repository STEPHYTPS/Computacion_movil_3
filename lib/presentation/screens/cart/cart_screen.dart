import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carrito')),
      body: Column(
        children: [
          const ListTile(
            title: Text('Perfume ejemplo'),
            trailing: Text('\$90.000'),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Compra realizada')));
            },
            child: const Text('Comprar'),
          ),
        ],
      ),
    );
  }
}
