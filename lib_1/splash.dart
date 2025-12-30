import 'dart:async';
import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full screen splash image
          Positioned.fill(
            child: Image.asset(
              'assets/app_images/splash_bg.png',
              fit: BoxFit.cover,
            ),
          ),
          // Centered loader
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SizedBox(height: 12),
                // CircularProgressIndicator(color: Colors.white),
              ],
            ),
          ),
          // Premium badge at the bottom center
          Positioned(
            bottom: 44,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/app_images/premiumbadge.png',
                height: 60,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
