import 'package:day3/data/models/product_models.dart';
import 'package:day3/data/servecis/product_services.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _list = [];
  List<String> _categories = [];
  bool _isLoading = true;

  final ProductServices _productServices = ProductServices();

  List<Product> get list => _list;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;

  ProductProvider() {
    getCategories();
  }

  Future<void> getCategories() async {
    _categories = await _productServices.getCategories();

    _categories.insert(0, 'All');

    if (_categories.isNotEmpty) {
      await getProductsByCategory(_categories[0]);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> getProductsByCategory(String category) async {
    _isLoading = true;
    notifyListeners();

    if (category == 'All') {
    _list = await _productServices.getAllProducts();
  } else {
    _list = await _productServices.getProductsByCategory(category);
  }
    _isLoading = false;
    notifyListeners();
  }
}
