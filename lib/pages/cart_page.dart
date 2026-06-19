import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import'../providers/cart_providers.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});
  

@override
Widget build(BuildContext context, WidgetRef ref) {



  final cartItems = ref.watch(cartProvider);

  return Scaffold(
    appBar: AppBar(
      title: const Text('Shopping Cart'),
    ),

    body: cartItems.isEmpty
        ? const Center(
            child: Text('Cart is Empty'),
          )
        : ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {

              final product = cartItems[index];

              return ListTile(
                leading: Image.asset(
                  product.image,
                  width: 60,
                ),
                title: Text(product.title),
                subtitle: Text(
                  '\$${product.price}',
                ),
              );
            },
          ),
    );
  }
}