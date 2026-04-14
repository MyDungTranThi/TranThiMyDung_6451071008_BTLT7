
import '../data/models/user.dart';
import '../data/services/api_services.dart';

class UserController {
  Future<List<User>> getUsers() {
    return ApiService.fetchUsers();
  }
}