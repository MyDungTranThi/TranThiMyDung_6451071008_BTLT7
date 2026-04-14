import 'package:flutter/material.dart';
import '../../../data/models/user.dart';

class UserItem extends StatelessWidget {
  final User user;

  const UserItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(user.id.toString())),
      title: Text(user.name),
      subtitle: Text(user.email),
    );
  }
}