import '../data/models/user.dart';
import '../data/services/api_services.dart';

class UserController {
  Future<List<User>> getUsers() {
    return ApiService.fetchUsers();
  }

  Future<Map<String, dynamic>> createPost(
    String title,
    String body,
  ) {
    return ApiService.createPost(title, body);
  }

  Future<User> updateUser(
    int id,
    String name,
    String email,
  ) {
    return ApiService.updateUser(id, name, email);
  }

  Future<bool> deleteUser(int id) {
    return ApiService.deleteUser(id);
  }

  Future<List<User>> searchUsers(String keyword) {
    return ApiService.searchUsers(keyword);
  }

  Future<List<User>> refreshUsers() {
    return ApiService.refreshUsers();
  }
}