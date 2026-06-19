import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';

class CartNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    return [];
  }

  void addProduct(Product product) {
    state = [...state, product];
  }

  void removeProduct(Product product) {
    state = state
        .where((item) => item.id != product.id)
        .toList();
  }
}

final cartProvider =
    NotifierProvider<CartNotifier, List<Product>>(
  CartNotifier.new,
);