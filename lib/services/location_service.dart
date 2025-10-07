import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:laboratorium/models/province_model.dart';
import 'package:laboratorium/shared/shared_values.dart';

class LocationService {
  static const storage = FlutterSecureStorage();

  static Future<List<Province>> getProvinces() async {
    final token = await storage.read(key: "token");
    final response = await http.get(
      Uri.parse('$baseUrl/transaction/pengajuan'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['data']['provinces'] as List)
          .map((json) => Province.fromJson(json))
          .toList();
    } else {
      throw Exception("Gagal memuat data");
    }
  }
}
