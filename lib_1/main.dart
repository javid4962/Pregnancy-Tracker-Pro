import 'package:flutter/material.dart';
import 'splash.dart';

void main() {
  runApp(const PregnancyTrackerApp());
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class PregnancyTrackerApp extends StatelessWidget {
  const PregnancyTrackerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      // theme: ThemeData.dark(),
      home: const SplashScreen(),
      // home: const BabyWeekScreen(),
    );
  }
}
