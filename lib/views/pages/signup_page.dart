import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laboratorium/blocs/auth/auth_bloc.dart';
import 'package:laboratorium/shared/theme.dart';
import 'package:laboratorium/views/pages/bottom_navigation_page.dart';
import 'package:laboratorium/views/widget/buttons.dart';
import 'package:laboratorium/views/widget/forms.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackgroundColor,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => const BottomnavigationPage()),
            );
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/logo.png'),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daftar',
                        textAlign: TextAlign.center,
                        style: blackTextStyle.copyWith(
                          fontSize: 18,
                          fontWeight: bold,
                        ),
                      ),
                      Text(
                        'Silahkan daftar untuk melanjutkan ke aplikasi.',
                        textAlign: TextAlign.center,
                        style: greyTextStyle.copyWith(
                          fontSize: 14,
                          fontWeight: regular,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                CustomFormField(title: 'Nama', controller: nameController),
                const SizedBox(height: 20),
                CustomFormField(title: 'Email', controller: emailController),
                const SizedBox(height: 20),
                CustomFormField(
                    title: 'Password',
                    controller: passwordController,
                    obscureText: true),
                const SizedBox(height: 10),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text('Password terdiri dari 8 karakter',
                      style: greyTextStyle.copyWith(
                          fontSize: 12, fontWeight: regular)),
                ),
                const SizedBox(height: 20),
                CustomFormField(
                    title: 'Confirmation Password',
                    controller: confirmPasswordController,
                    obscureText: true),
                const SizedBox(height: 10),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text('Password terdiri dari 8 karakter',
                      style: greyTextStyle.copyWith(
                          fontSize: 12, fontWeight: regular)),
                ),
                const SizedBox(height: 20),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return state is AuthLoading
                        ? const CircularProgressIndicator()
                        : CustomFilledButton(
                            title: 'Daftar',
                            onPressed: () {
                              final name = nameController.text.trim();
                              final email = emailController.text.trim();
                              final password = passwordController.text.trim();
                              final confirmPassword =
                                  confirmPasswordController.text.trim();
                              context.read<AuthBloc>().add(
                                    RegisterEvent(
                                      name: name,
                                      email: email,
                                      password: password,
                                      passwordConfirmation: confirmPassword,
                                    ),
                                  );
                            },
                          );
                  },
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sudah punya akun? ',
                      style: greyTextStyle.copyWith(fontSize: 12),
                    ),
                    CustomTextButton(
                      title: 'Masuk',
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/signin');
                      },
                      width: 50,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
