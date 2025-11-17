import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:wavy_app_admin/screens/onboarding_screen/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 400,
          height: 400,
          color: Colors.transparent,
          child: const RiveAnimation.asset(
            'assets/riv/splash.riv',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
