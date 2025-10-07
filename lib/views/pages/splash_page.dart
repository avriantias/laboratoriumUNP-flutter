import 'package:flutter/material.dart';
import 'package:laboratorium/services/secureStorage_service.dart';
import 'package:laboratorium/shared/theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final SecureStorageService secureStorageService = SecureStorageService();

  @override
  void initState() {
    super.initState();
    _checkToken(); // Panggil fungsi pengecekan token saat halaman dimulai
  }

  // Fungsi untuk mengecek token
  Future<void> _checkToken() async {
    String? token = await secureStorageService.getToken();
    if (token != null) {
      // Jika token ditemukan, arahkan ke halaman utama
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, '/bottomNavigationPage');
    } else {
      // Jika token tidak ditemukan, arahkan ke halaman login
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, '/signin');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackgroundColor,
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/logo.png'),
            ),
          ),
        ),
      ),
    );
  }
}
