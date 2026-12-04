import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class UserApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client client;

  UserApiService({http.Client? client}) : client = client ?? http.Client();

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await client
          .get(Uri.parse('$baseUrl/users'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        return data
            .map((item) => UserModel.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Check your connection and try again.');
    }
  }

  Future<UserModel> fetchUserById(int id) async {
    try {
      final response = await client
          .get(Uri.parse('$baseUrl/users/$id'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;
        return UserModel.fromJson(data);
      } else {
        throw Exception('Failed to load user details');
      }
    } catch (e) {
      throw Exception('Check your connection and try again.');
    }
  }

  Future<UserModel> addUser({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      final response = await client
          .post(
            Uri.parse('$baseUrl/users'),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode({
              'name': name.trim(),
              'email': email.trim(),
              'phone': phone.trim(),
            }),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> data =
            jsonDecode(response.body) as Map<String, dynamic>;
        return UserModel.fromJson(data, isNew: true);
      } else {
        throw Exception('Failed to add user');
      }
    } catch (e) {
      throw Exception('Could not add user. Please try again.');
    }
  }
}
