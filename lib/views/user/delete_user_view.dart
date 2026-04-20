
import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';
import '../../data/models/user.dart';

class DeleteUserView extends StatefulWidget {
  const DeleteUserView({super.key});

  @override
  State<DeleteUserView> createState() => _DeleteUserViewState();
}

class _DeleteUserViewState extends State<DeleteUserView> {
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

  Future<void> deleteUser(int id) async {
    final success = await controller.deleteUser(id);

    if (success) {
      users.removeWhere((e) => e.id == id);

      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Deleted successfully"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Delete User"),
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (_, index) {
          final user = users[index];

          return ListTile(
            title: Text(user.name),
            subtitle: Text(user.email),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => deleteUser(user.id),
            ),
          );
        },
      ),
    );
  }
}