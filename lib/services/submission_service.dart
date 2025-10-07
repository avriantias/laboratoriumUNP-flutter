import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:laboratorium/models/submission_model.dart';
import 'package:laboratorium/shared/shared_values.dart';

class SubmissionService {
  final storage = const FlutterSecureStorage();

  Future<List<SubmissionModel>> fetchSubmissions() async {
    String? token = await storage.read(key: 'token');
    final response = await http.get(
      Uri.parse('$baseUrl/transaction'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body)['data'] as List;
      return data.map((json) => SubmissionModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data pengajuan');
    }
  }
}
