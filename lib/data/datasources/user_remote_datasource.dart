import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user_model.dart';

class UserRemoteDataSource {
  static const String baseUrl = 'https://randomuser.me/api/?results=20';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List users = data['results'];
        
        // Convert each user JSON to UserModel
        return users.map((user) => UserModel.fromJson(user)).toList();
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
