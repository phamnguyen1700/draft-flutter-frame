import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final url = '${AppConstants.baseUrl}${AppConstants.usersEndpoint}';
      print('🔍 Login URL: $url');

      // Get all users from MockAPI
      final response = await client.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      print('📡 Response Status: ${response.statusCode}');
      print('📄 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> users = json.decode(response.body);
        print('👥 Users found: ${users.length}');

        // Find user with matching email and password
        final userData = users.firstWhere(
          (user) => user['email'] == email && user['password'] == password,
          orElse: () => null,
        );

        if (userData != null) {
          print('✅ User found: ${userData['name']}');
          return UserModel.fromJson(userData);
        } else {
          print('❌ No user found with email: $email');
          throw Exception('Invalid email or password');
        }
      } else {
        print('❌ API Error: ${response.statusCode}');
        throw Exception('Login failed: ${response.statusCode}');
      }
    } catch (e) {
      print('💥 Login Exception: $e');
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<UserModel> register(String email, String password) async {
    try {
      // Create new user in MockAPI
      final response = await client.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
          'name': email.split('@')[0],
          'photoUrl': null,
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 201) {
        final userData = json.decode(response.body);
        return UserModel.fromJson(userData);
      } else {
        throw Exception('Registration failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Mock logout - no actual API call needed
      print('User logged out successfully');
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final url = '${AppConstants.baseUrl}${AppConstants.usersEndpoint}';
      print('🔍 Get Current User URL: $url');

      // Get all users from MockAPI
      final response = await client.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      print('📡 Response Status: ${response.statusCode}');
      print('📄 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> users = json.decode(response.body);
        print('👥 Users found: ${users.length}');

        // Return first user as current user (you can modify this logic as needed)
        if (users.isNotEmpty) {
          final userData = users.first;
          print('✅ Current user: ${userData['name']}');
          return UserModel.fromJson(userData);
        } else {
          print('❌ No users found');
          return null;
        }
      } else {
        print('❌ API Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('💥 Get Current User Exception: $e');
      return null;
    }
  }
}
