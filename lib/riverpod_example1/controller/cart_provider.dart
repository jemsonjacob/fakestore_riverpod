import 'package:flutter_riverpod/legacy.dart';
import 'package:statemngnt_riverpod/riverpod_example1/model/product_model.dart';

class CartNotifier extends StateNotifier<List<ProductModel>> {
  CartNotifier() : super([]);

  void addToCart(ProductModel product) {
    state = [...state, product];
  }

  void removeFromCart(ProductModel product) {
    state = state.where((item) => item.id != product.id).toList();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<ProductModel>>((
  ref,
) {
  return CartNotifier();
});
