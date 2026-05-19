import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:statemngnt_riverpod/riverpod_example1/controller/cart_provider.dart';
import 'package:statemngnt_riverpod/riverpod_example1/controller/product_provider.dart';
import 'package:statemngnt_riverpod/riverpod_example1/controller/wishlist_provider.dart';

import 'package:statemngnt_riverpod/riverpod_example1/screens/cart_screen.dart';
import 'package:statemngnt_riverpod/riverpod_example1/screens/wishlist_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productProvider);
    final cartItems = ref.watch(cartProvider);
    final wishListItems = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riverpod Shop"),
        actions: [
          // CART BUTTON
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
                icon: const Icon(Icons.shopping_bag),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: CircleAvatar(
                  radius: 8,
                  child: Text(
                    cartItems.length.toString(),
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ),
            ],
          ),

          // WISHLIST BUTTON
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WishlistScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.favorite),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: CircleAvatar(
                  radius: 8,
                  child: Text(
                    wishListItems.length.toString(),
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            child: ListTile(
              title: Text(product.title),
              subtitle: Text("₹ ${product.price}"),
              trailing: SizedBox(
                width: 100,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        ref.read(cartProvider.notifier).addToCart(product);
                      },
                      icon: const Icon(Icons.shopping_bag),
                    ),
                    IconButton(
                      onPressed: () {
                        ref
                            .read(wishlistProvider.notifier)
                            .addtoWishlist(product);
                      },
                      icon: const Icon(Icons.favorite),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
