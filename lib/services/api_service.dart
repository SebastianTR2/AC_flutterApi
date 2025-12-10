import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/user.dart';
import '../models/cart.dart';

class ApiService {
  final String baseUrl = 'https://fakestoreapi.com';

  // --- Products ---
  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));
    if (response.statusCode == 200) {
      List body = jsonDecode(response.body);
      return body.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Error loading products');
  }

  Future<Product> getProduct(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));
    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error loading product');
  }

  Future<List<String>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/products/categories'));
    if (response.statusCode == 200) {
      return List<String>.from(jsonDecode(response.body));
    }
    throw Exception('Error loading categories');
  }

  Future<Product> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Product.fromJson(jsonDecode(response.body));
    }
    throw Exception('Error creating product');
  }
  
  // Method to delete/update would go here, similar logic.
  // For brevity/DRY, implementing delete generically might be cleaner but explicit is fine.
  
  Future<void> deleteProduct(int id) async {
     await http.delete(Uri.parse('$baseUrl/products/$id'));
  }

  Future<Product> updateProduct(int id, Product product) async {
     final response = await http.put(
       Uri.parse('$baseUrl/products/$id'),
       headers: {'Content-Type': 'application/json'},
       body: jsonEncode(product.toJson()),
     );
     if (response.statusCode == 200) {
        return Product.fromJson(jsonDecode(response.body));
     }
     throw Exception('Error updating product');
  }

  // --- Users ---
  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    if (response.statusCode == 200) {
      List body = jsonDecode(response.body);
      return body.map((e) => User.fromJson(e)).toList();
    }
    throw Exception('Error loading users');
  }

  Future<User> addUser(User user) async {
    final response = await http.post(Uri.parse('$baseUrl/users'), body: jsonEncode(user.toJson()), headers: {'Content-Type': 'application/json'});
    if (response.statusCode == 200 || response.statusCode == 201) {
       // FakeStoreAPI returns weird structure sometimes on create but usually id. 
       // We'll just assume success logic
       return User.fromJson(jsonDecode(response.body)); // Wait, fakes store returns just ID most times?
       // Let's verify documentation. FakeStore create user returns the object with new ID.
    }
    throw Exception('Error creating user');
  }
  
  Future<void> deleteUser(int id) async {
    await http.delete(Uri.parse('$baseUrl/users/$id'));
  }
  
  Future<User> updateUser(int id, User user) async {
      final response = await http.put(Uri.parse('$baseUrl/users/$id'), body: jsonEncode(user.toJson()), headers: {'Content-Type': 'application/json'});
      return User.fromJson(jsonDecode(response.body));
  }


  // --- Carts ---
  Future<List<Cart>> getCarts() async {
    final response = await http.get(Uri.parse('$baseUrl/carts'));
    if (response.statusCode == 200) {
      List body = jsonDecode(response.body);
      return body.map((e) => Cart.fromJson(e)).toList();
    }
    throw Exception('Error loading carts');
  }
  
  // Simulate Create/Update/Delete for Cart (API supports it)
  Future<Cart> addCart(Cart cart) async {
      final response = await http.post(
        Uri.parse('$baseUrl/carts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(cart.toJson()),
      );
      return Cart.fromJson(jsonDecode(response.body));
  }
  
  Future<void> deleteCart(int id) async {
    await http.delete(Uri.parse('$baseUrl/carts/$id'));
  }
}
