import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_fakestore/models/product_model.dart';
import 'package:statemngnt_riverpod/riverpod_fakestore/services/product_service.dart';

final apiServiceProvider = Provider((ref) {
  return ProductService();
});

final productProvider = FutureProvider<List<Products>>((ref) {
  final apiServices = ref.read(apiServiceProvider);

  return apiServices.fetchProducts();
});
