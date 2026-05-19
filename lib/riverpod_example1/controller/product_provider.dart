import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_example1/model/product_model.dart';

final productProvider = Provider<List<ProductModel>>((ref) {
  return [
    ProductModel(id: 1, title: 'Lap', price: 50000),
    ProductModel(id: 2, title: 'Mobile', price: 15000),
    ProductModel(id: 3, title: 'Keyboard', price: 5000),
  ];
});
