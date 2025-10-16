import '../../data/models/user_model.dart';

// Abstract class defines the contract for user repository
abstract class UserRepository {
  Future<List<UserModel>> getUsers();
}

