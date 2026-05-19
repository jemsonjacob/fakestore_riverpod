import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_example1/controller/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final item = cartItems[index];

          return ListTile(
            title: Text(item.title),
            subtitle: Text("\$ ${item.price}"),
            trailing: IconButton(
              onPressed: () {
                ref.read(cartProvider.notifier).removeFromCart(item);
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}
