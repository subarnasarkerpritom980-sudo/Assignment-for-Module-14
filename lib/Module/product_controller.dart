import 'package:http/http.dart' as http;
import 'dart:convert';
import 'product_model.dart';
import 'urls.dart';

class ProductController {
  Future<List<ProductModel>> readProducts() async {
    final response = await http.get(Uri.parse(Urls.readProduct));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body)['data'];
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  Future<bool> createProduct(Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse(Urls.createProduct),
      body: body,
    );
    return response.statusCode == 200;
  }

  Future<bool> deleteProduct(String id) async {
    final response = await http.get(
      Uri.parse("${Urls.deleteProduct}$id"),
    );
    return response.statusCode == 200;
  }
}
