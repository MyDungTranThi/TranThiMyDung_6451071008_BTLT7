
import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';
import '../../data/models/user.dart';

class RefreshUserView extends StatefulWidget {
  const RefreshUserView({super.key});

  @override
  State<RefreshUserView> createState() => _RefreshUserViewState();
}

class _RefreshUserViewState extends State<RefreshUserView> {
  final controller = UserController();

  List<User> users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    users = await controller.getUsers();
    setState(() {});
  }

  Future<void> refreshData() async {
    users = await controller.refreshUsers();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pull To Refresh"),
      ),
      body: RefreshIndicator(
        onRefresh: refreshData,
        child: ListView.builder(
          itemCount: users.length,
          itemBuilder: (_, index) {
            final user = users[index];

            return ListTile(
              title: Text(user.name),
              subtitle: Text(user.email),
            );
          },
        ),
      ),
    );
  }
}