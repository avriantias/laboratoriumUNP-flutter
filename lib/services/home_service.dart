import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:laboratorium/models/home_model.dart';
import 'package:laboratorium/shared/shared_values.dart';

class HomeService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<HomeModel> fetchHomeData() async {
    String? token = await _storage.read(key: 'token');
    if (token == null) throw Exception('Token not found');

    final response = await http.get(
      Uri.parse("$baseUrl/home"),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body)["data"];
      return HomeModel.fromJson(data);
    } else {
      throw Exception('Failed to load home data');
    }
  }
}
