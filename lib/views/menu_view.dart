// lib/views/menu_view.dart

import 'package:flutter/material.dart';
import 'product/product_detail_view.dart';
import '../views/user/user_list_view.dart';
import '../views/user/create_post_view.dart';
import '../views/user/update_user_view.dart';
import '../views/user/delete_user_view.dart';
import '../views/user/search_user_view.dart';
import '../views/user/refresh_user_view.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  Widget menuButton(
    BuildContext context,
    String title,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
          },
          child: Text(title),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            menuButton(context, "Bài 1: User List", const UserListView()),
            menuButton(context, "Bài 2: Product Detail", const ProductDetailView()),
            menuButton(context, "Bài 3: Create Post", const CreatePostView()),
            menuButton(context, "Bài 4: Update User", const UpdateUserView()),
            menuButton(context, "Bài 5: Delete User", const DeleteUserView()),
            menuButton(context, "Bài 6: Search User", const SearchUserView()),
            menuButton(context, "Bài 7: Pull To Refresh", const RefreshUserView()),
          ],
        ),
      ),
    );
  }
}