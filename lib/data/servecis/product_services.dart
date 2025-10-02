import 'package:dio/dio.dart';
import 'package:day3/data/models/product_models.dart';

class ProductServices {
  final Dio _dio = Dio();

  Future<List<String>> getCategories() async {
    final res = await _dio.get('https://dummyjson.com/products/categories');
    if (res.statusCode == 200) {
      final List data = res.data;
      return data.map((e) => e['slug'] as String).toList();
    }
    return [];
  }

  Future<List<Product>> getAllProducts() async {
    final res = await _dio.get('https://dummyjson.com/products');
    if (res.statusCode == 200) {
      final List data = res.data['products'];
      return data.map((e) => Product.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final res = await _dio.get(
      'https://dummyjson.com/products/category/$category',
    );
    if (res.statusCode == 200) {
      final List data = res.data['products'];
      return data.map((e) => Product.fromJson(e)).toList();
    }
    return [];
  }
}
