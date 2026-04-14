import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/product.dart';

class ApiService {
  static Future<List<User>> fetchUsers() async {
  final res = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/users'),
    headers: {
      'Accept': 'application/json',
    },
  );

  print(res.statusCode); // debug

  if (res.statusCode == 200) {
    final List data = json.decode(res.body);
    return data.map((e) => User.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load users: ${res.statusCode}');
  }
}

  static Future<Product> fetchProduct() async {
    final res = await http.get(Uri.parse('https://fakestoreapi.com/products/1'));

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      return Product.fromJson(data);
    } else {
      throw Exception('Failed to load product');
    }
  }
}
