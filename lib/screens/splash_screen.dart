import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_development_project/screens/sign_in.dart';
import 'package:mobile_development_project/services/hive_operations.dart';
import '../app_colors.dart';
import '../services/auth.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  final AuthService _auth = AuthService();
  late final user;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    _initalize();
  }

  Future<void> _initalize() async {
    user = await _auth.checkAuthState();
    if (user != null) {await hiveInit(_auth.getEmail()!);}
    await _navigateUser(user);
  }

  Future<void> _navigateUser(User? user) async {
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      if (user != null && _auth.isEmailVerified()) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const SignIn(loggedIn:true))
        );
      } else {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const SignIn(loggedIn:false))
        );
      }
    }
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: AppColors.background,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage('app_assets/images/camping_image.png')),
            Lottie.asset(
              'app_assets/animations/loading_dots.json',
              width: 200,
              height: 200,
              repeat: true
            )
          ]),
        ),
      );
  }
}