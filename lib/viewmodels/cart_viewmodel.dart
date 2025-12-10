import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../services/api_service.dart';

class CartViewModel with ChangeNotifier {
  final ApiService _api = ApiService();
  List<Cart> _carts = [];
  bool _isLoading = false;

  List<Cart> get carts => _carts;
  bool get isLoading => _isLoading;

  Future<void> fetchCarts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _carts = await _api.getCarts();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteCart(int id) async {
    await _api.deleteCart(id);
    _carts.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  Future<dynamic> getProductDetails(int id) async {
    return _api.getProduct(id);
  }
}
