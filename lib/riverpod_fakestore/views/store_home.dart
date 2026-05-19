import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_fakestore/controller/product_provider.dart';

class StoreHome extends ConsumerWidget {
  const StoreHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Fake Store(riverpod)")),
      body: products.when(
        data: (products) {
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                child: ListTile(
                  leading: Image.network(product.image, width: 20, height: 20),
                  title: Text(product.title),
                  subtitle: Text("\$ ${product.price.toString()}"),
                ),
              );
            },
          );
        },
        error: (error, stackTrace) {
          return Center(child: Text("Error"));
        },
        loading: () {
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
