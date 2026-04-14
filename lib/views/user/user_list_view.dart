import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';
import '../../data/models/user.dart';
import '../../common/widget/loading_widget.dart';
import '../../common/widget/error_widget.dart';
import 'widgets/user_item.dart';

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController();

    return Scaffold(
      appBar: AppBar(title: const Text('Users - 6451071008')),
      body: FutureBuilder<List<User>>(
        future: controller.getUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          } else if (snapshot.hasError) {
            return ErrorView(message: snapshot.error.toString());
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return UserItem(user: users[index]);
            },
          );
        },
      ),
    );
  }
}