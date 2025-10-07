import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:laboratorium/models/payment_model.dart';
import 'package:laboratorium/shared/shared_values.dart';
import 'package:path/path.dart';

class PaymentService {
  final storage = const FlutterSecureStorage();

  Future<List<PaymentModel>> fetchPayments() async {
    final token = await storage.read(key: 'token');

    if (token == null) {
      throw Exception("Token tidak ditemukan");
    }

    final response = await http.get(
      Uri.parse('$baseUrl/payment'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      List<dynamic> data = responseData['data'];
      return data.map((json) => PaymentModel.fromJson(json)).toList();
    } else {
      throw Exception("Gagal mengambil data pembayaran");
    }
  }

  Future<bool> updatePayment({
    required int paymentId,
    required String paymentMethod,
    File? paymentProof, // Gambar dalam format File
  }) async {
    try {
      String? token = await storage.read(key: 'token');
      if (token == null) throw Exception("Token tidak ditemukan");

      final url = Uri.parse('$baseUrl/payment/$paymentId');

      var request =
          http.MultipartRequest('POST', url); // ✅ Gunakan MultipartRequest
      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json', // ✅ Pastikan format respons JSON
      });

      // ✅ Tambahkan metode pembayaran ke form-data
      request.fields['payment_method'] = paymentMethod;

      // ✅ Tambahkan bukti pembayaran jika ada
      if (paymentProof != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'payment_proof', // ✅ Nama field sesuai API
            paymentProof.path,
            filename: basename(paymentProof.path),
          ),
        );
      }

      // ✅ Kirim request
      var response = await request.send();
      // ignore: unused_local_variable
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
