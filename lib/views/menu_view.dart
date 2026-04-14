import 'package:flutter/material.dart';
import 'product/product_detail_view.dart';
import 'user/user_list_view.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu - 6451071008")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UserListView()),
                );
              },
              child: const Text("Bài 1: User List"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductDetailView()),
                );
              },
              child: const Text("Bài 2: Product Detail"),
            ),
          ],
        ),
      ),
    );
  }
}