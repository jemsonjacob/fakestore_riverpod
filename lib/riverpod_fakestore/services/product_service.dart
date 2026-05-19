import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:statemngnt_riverpod/riverpod_fakestore/models/product_model.dart';

class ProductService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  Future<List<Products>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      // debugPrint(jsonList.toString());
      return jsonList
          .map((json) => Products.fromJson(json))
          .toList(); //it loops through each item, and change that to the prodect model object
    } else {
      throw Exception("Failed to load producsts");
    }
  }
}
