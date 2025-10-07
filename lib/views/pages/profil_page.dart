import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laboratorium/blocs/auth/auth_bloc.dart';
import 'package:laboratorium/shared/theme.dart';
import 'package:laboratorium/views/pages/profil_setting_page.dart';
import 'package:laboratorium/views/pages/signin_page.dart';
import 'package:laboratorium/views/widget/profile_menu.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackgroundColor,
      appBar: AppBar(
        backgroundColor: lightBackgroundColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'My Profile',
          style: blackTextStyle.copyWith(
            fontSize: 22,
            fontWeight: semibold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/profile_picture.png'),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // 🔹 Ambil data user dari AuthBloc
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is AuthAuthenticated) {
                      final user = state.user;
                      return Column(
                        children: [
                          Text(
                            user.name,
                            style: blackTextStyle.copyWith(
                              fontSize: 20,
                              fontWeight: medium,
                            ),
                          ),
                          Text(
                            user.email,
                            style: orangeTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: semibold,
                            ),
                          ),
                        ],
                      );
                    }

                    // Kalau belum login / state lain
                    return Column(
                      children: [
                        Text(
                          'Guest User',
                          style: blackTextStyle.copyWith(
                            fontSize: 20,
                            fontWeight: medium,
                          ),
                        ),
                        Text(
                          'guest@example.com',
                          style: orangeTextStyle.copyWith(
                            fontSize: 14,
                            fontWeight: semibold,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 40),
                ProfileMenu(
                  iconUrl: 'assets/ic_detail_profile.png',
                  title: 'Profile Settings',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilSettingPage(),
                      ),
                    );
                  },
                ),
                ProfileMenu(
                  iconUrl: 'assets/ic_keluar.png',
                  title: 'Keluar',
                  onTap: () {
                    context.read<AuthBloc>().add(LogoutEvent());
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SigninPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
