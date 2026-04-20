import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/product.dart';

class ApiService {
  static Future<List<User>> fetchUsers() async {
    final res = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    final List data = jsonDecode(res.body);
    return data.map((e) => User.fromJson(e)).toList();
  }

  static Future<Product> fetchProduct() async {
    final res = await http.get(
      Uri.parse('https://fakestoreapi.com/products/1'),
    );

    return Product.fromJson(jsonDecode(res.body));
  }

  static Future<Map<String, dynamic>> createPost(
    String title,
    String body,
  ) async {
    final res = await http.post(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'body': body,
        'userId': 1,
      }),
    );

    return jsonDecode(res.body);
  }

  static Future<User> updateUser(
    int id,
    String name,
    String email,
  ) async {
    final res = await http.put(
      Uri.parse('https://jsonplaceholder.typicode.com/users/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
      }),
    );

    return User.fromJson(jsonDecode(res.body));
  }

  static Future<bool> deleteUser(int id) async {
    final res = await http.delete(
      Uri.parse('https://jsonplaceholder.typicode.com/users/$id'),
    );

    return res.statusCode == 200;
  }

  static Future<List<User>> searchUsers(String keyword) async {
    final users = await fetchUsers();

    return users.where((user) {
      return user.name.toLowerCase().contains(
            keyword.toLowerCase(),
          );
    }).toList();
  }

  static Future<List<User>> refreshUsers() async {
    return await fetchUsers();
  }
}