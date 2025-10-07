import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:laboratorium/models/parameter_model.dart';
import 'package:laboratorium/shared/shared_values.dart';

class ParameterService {
  final _storage = const FlutterSecureStorage();

  Future<List<Parameter>> fetchParameter() async {
    String? token = await _storage.read(key: 'token');
    if (token == null) throw Exception('Token not found');

    final response = await http.get(
      Uri.parse("$baseUrl/transaction/pengajuan"),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> paramList = data['data']['parameters'];
      return paramList.map((e) => Parameter.fromJson(e)).toList();
    } else {
      throw Exception(
          'Failed to load parameter, status code: ${response.statusCode}');
    }
  }
}
