import 'dart:async';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'package:pregnancy_tracker_pro/intro.dart'; // your intro screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _hold = Duration(seconds: 4);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_hold, _decideNext);
  }

  /* ─────────────────────────  NAVIGATION LOGIC  ───────────────────────── */

  Future<void> _decideNext() async {
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final lang = prefs.getString('selectedLang'); // null if not chosen yet

    final Widget next =
        (lang == null) ? const IntroScreen() : const HomeScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => next,
        transitionDuration: const Duration(milliseconds: 350),
        transitionsBuilder:
            (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /* ───────────────────────────────  UI  ─────────────────────────────── */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/app_images/splash_bg.png', fit: BoxFit.cover),
          const Center(child: SizedBox()), // put logo / loader here
        ],
      ),
    );
  }
}
