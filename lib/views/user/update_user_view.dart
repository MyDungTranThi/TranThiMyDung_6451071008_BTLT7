
import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class UpdateUserView extends StatefulWidget {
  const UpdateUserView({super.key});

  @override
  State<UpdateUserView> createState() => _UpdateUserViewState();
}

class _UpdateUserViewState extends State<UpdateUserView> {
  final controller = UserController();

  final idController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  Future<void> updateUser() async {
    await controller.updateUser(
      int.parse(idController.text),
      nameController.text,
      emailController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Updated successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update User"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "User ID",
              ),
            ),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "New Name",
              ),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "New Email",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateUser,
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}