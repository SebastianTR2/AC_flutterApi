import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _api = ApiService();
  List<Product> _products = [];
  List<Product> _filterdProducts = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String _activeCategory = 'All';

  List<Product> get products => _filterdProducts;
  List<String> get categories => ['All', ..._categories];
  bool get isLoading => _isLoading;
  String get activeCategory => _activeCategory;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _products = await _api.getProducts();
      _filterdProducts = List.from(_products);
      _categories = await _api.getCategories();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterByCategory(String category) {
    _activeCategory = category;
    if (category == 'All') {
      _filterdProducts = List.from(_products);
    } else {
      _filterdProducts = _products.where((p) => p.category == category).toList();
    }
    notifyListeners();
  }
  
  void search(String query) {
     if (query.isEmpty) {
       filterByCategory(_activeCategory);
       return;
     }
     _filterdProducts = _products.where((p) => p.title.toLowerCase().contains(query.toLowerCase())).toList();
     if (_activeCategory != 'All') {
       _filterdProducts = _filterdProducts.where((p) => p.category == _activeCategory).toList();
     }
     notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    _isLoading = true;
    notifyListeners();
    try {
      final newProduct = await _api.addProduct(product);
      _products.insert(0, newProduct); // Local update
      filterByCategory(_activeCategory); // Refresh view
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await _api.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      filterByCategory(_activeCategory);
    } catch (e) {
      debugPrint(e.toString());
    }
  }
  
    Future<void> updateProduct(int id, Product product) async {
    try {
      await _api.updateProduct(id, product);
       final index = _products.indexWhere((p) => p.id == id);
       if(index != -1) {
         _products[index] = product; // Assuming ID is preserved or we merge
         filterByCategory(_activeCategory);
       }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
