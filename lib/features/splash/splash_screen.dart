import 'package:flutter/material.dart';

import '../../core/routing/routes.dart';
import '../../core/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacementNamed(context, Routes.onboarding);
    // أو Routes.login حسب ما تحب يفتح بعد الـ splash
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/logo/logo.png", // لوجو المستشفى
              height: 300,
              width: double.infinity,
            ),
            const SizedBox(height: 20),
            const Text(
              "American Hospital",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.textcolor,
              ),
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(
              color: AppTheme.primary,
            )
          ],
        ),
      ),
    );
  }
}
