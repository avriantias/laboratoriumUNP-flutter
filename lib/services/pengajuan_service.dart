import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:laboratorium/shared/shared_values.dart';
import 'package:path/path.dart';

class PengajuanService {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<http.Response> submitPengajuan(
      Map<String, dynamic> data, File? fileSurat) async {
    String? token = await storage.read(key: "token");

    if (token == null) {
      throw Exception("Token tidak ditemukan. Silakan login ulang.");
    }

    var uri = Uri.parse("$baseUrl/transaction/pengajuan");

    var request = http.MultipartRequest("POST", uri);
    request.headers['Authorization'] = "Bearer $token";

    // 🔹 Tambahkan semua field kecuali file
    data.forEach((key, value) {
      if (key == "details") {
        request.fields[key] =
            jsonEncode(value); // ✅ Kirim details sebagai JSON string
      } else {
        request.fields[key] = value.toString();
      }
    });

    // 🔹 Tambahkan file jika ada
    if (fileSurat != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'file_surat',
        fileSurat.path,
        filename: basename(fileSurat.path),
      ));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    return response;
  }
}
