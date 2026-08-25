import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  static const String baseUrl =
      'https://crud-api-ostad-live.onrender.com/api/v1';

  static Future<List<ProductModel>> getProducts() async {
    final Uri url = Uri.parse('$baseUrl/ReadProduct');

    final http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);

      final List<dynamic> productList = responseData['data'] ?? [];

      return productList.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception(
        'Failed to load products. Status Code: ${response.statusCode}',
      );
    }
  }

  static Future<bool> createProduct(ProductModel product) async {
    final Uri url = Uri.parse('$baseUrl/CreateProduct');

    final http.Response response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      throw Exception(
        'Failed to create product. Status Code: ${response.statusCode}',
      );
    }
  }

  static Future<bool> updateProduct(String id, ProductModel product) async {
    final Uri url = Uri.parse('$baseUrl/UpdateProduct/$id');

    final http.Response response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      throw Exception(
        'Failed to update product. Status Code: ${response.statusCode}',
      );
    }
  }

  static Future<bool> deleteProduct(String id) async {
    final Uri url = Uri.parse('$baseUrl/DeleteProduct/$id');

    final http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception(
        'Failed to delete product. Status Code: ${response.statusCode}',
      );
    }
  }
}
