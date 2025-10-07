import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:laboratorium/models/user_model.dart';
import 'package:laboratorium/shared/shared_values.dart';

class AuthService {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  Future<User> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);

      final token = responseData['data']?['token'] ?? '';
      final userData = responseData['data']?['user'];

      if (token.isEmpty || userData == null) {
        throw Exception('Login gagal: Token atau user tidak ditemukan');
      }

      await secureStorage.write(key: 'token', value: token);
      return User.fromJson(userData);
    } else {
      throw Exception('Login gagal: ${response.reasonPhrase}');
    }
  }

  Future<User> register(String name, String email, String password,
      String passwordConfirmation) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      }),
    );

    if (response.statusCode == 201) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);

      final token = responseData['data']?['token'] ?? '';
      final userData = responseData['data']?['user'];

      if (token.isEmpty || userData == null) {
        throw Exception('Registrasi gagal: Token atau user tidak ditemukan');
      }

      await secureStorage.write(key: 'token', value: token);
      return User.fromJson(userData);
    } else {
      throw Exception('Registrasi gagal: ${response.reasonPhrase}');
    }
  }

  Future<void> logout() async {
    await secureStorage.delete(key: 'token');
  }
}
