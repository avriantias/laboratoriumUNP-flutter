import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laboratorium/blocs/home/home_bloc.dart';
import 'package:laboratorium/blocs/location/location_bloc.dart';
import 'package:laboratorium/blocs/parameter/parameter_bloc.dart';
import 'package:laboratorium/blocs/payment/payment_bloc.dart';
import 'package:laboratorium/blocs/pengajuan/pengajuan_bloc.dart';
import 'package:laboratorium/blocs/submission/submission_bloc.dart';
import 'package:laboratorium/services/home_service.dart';
import 'package:laboratorium/services/parameter_service.dart';
import 'package:laboratorium/services/payment_service.dart';
import 'package:laboratorium/services/pengajuan_service.dart';
import 'package:laboratorium/services/submission_service.dart';
import 'blocs/auth/auth_bloc.dart';
import 'package:laboratorium/services/auth_service.dart';
import 'package:laboratorium/views/pages/bottom_navigation_page.dart';
import 'package:laboratorium/views/pages/home_page.dart';
import 'package:laboratorium/views/pages/signin_page.dart';
import 'package:laboratorium/views/pages/signup_page.dart';
import 'package:laboratorium/views/pages/splash_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(authService: AuthService()),
        ),
        BlocProvider(
          create: (context) => LocationBloc(),
        ),
        BlocProvider(
          create: (context) => ParameterBloc(ParameterService()),
        ),
        BlocProvider(
          create: (context) => HomeBloc(HomeService()),
        ),
        BlocProvider(
          create: (context) => SubmissionBloc(SubmissionService()),
        ),
        BlocProvider(
          create: (context) => PengajuanBloc(PengajuanService()),
        ),
        BlocProvider(
          create: (context) => PaymentBloc(PaymentService()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          '/': (context) => const SplashPage(),
          '/signin': (context) => const SigninPage(),
          '/signup': (context) => const SignupPage(),
          '/home': (context) => const HomePage(),
          '/bottomNavigationPage': (context) => const BottomnavigationPage(),
        },
      ),
    );
  }
}
