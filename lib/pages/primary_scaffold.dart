import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PrimaryScaffold extends StatelessWidget {
  final Widget? bottomNavigationBar;
  final Widget body;
  final String title;

  const PrimaryScaffold({
    super.key,
    required this.title,
    required this.body,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
          actions: [
    IconButton(
      onPressed: () {

      context.go('/cart');  
      },
      icon: const Icon(
        Icons.shopping_cart_outlined,
      ),
    ),
  ],
        
      ),
      body: SafeArea(
        
        child: body
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}

