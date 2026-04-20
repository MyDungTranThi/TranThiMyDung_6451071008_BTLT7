
import 'package:flutter/material.dart';
import '../../controllers/user_controller.dart';

class CreatePostView extends StatefulWidget {
  const CreatePostView({super.key});

  @override
  State<CreatePostView> createState() => _CreatePostViewState();
}

class _CreatePostViewState extends State<CreatePostView> {
  final controller = UserController();

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  Future<void> createPost() async {
    await controller.createPost(
      titleController.text,
      bodyController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Post created successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Post"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
              ),
            ),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(
                labelText: "Body",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: createPost,
              child: const Text("Create"),
            ),
          ],
        ),
      ),
    );
  }
}