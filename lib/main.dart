// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'splash.dart';
import 'supporting/language_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /* ───────── FULL-SCREEN CONFIG ───────── */
  // 1️⃣   Auto-hide both bars – swipe to reveal
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor:
          Colors.white, // Makes the status bar fully transparent
      statusBarIconBrightness: Brightness.dark, // Sets the icons to white
    ),
  );

  /* ───────── ADS ───────── */
  // AppOpenAdManager.loadAd();             // uncomment if you want an app-open ad

  /* ───────── APP ROOT ───────── */
  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: const PregnancyTrackerApp(),
    ),
  );
}

/* ────────────────────────────────────────────────────────────────────── */

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class PregnancyTrackerApp extends StatelessWidget {
  const PregnancyTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // current locale comes from the provider
    final locale = context.watch<LanguageProvider>().locale;

    return MaterialApp(
      title: 'Pregnancy Tracker Pro',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('ta'),
        Locale('kn'),
        Locale('te'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // You can keep using your SplashScreen as the first route
      home: const SplashScreen(),
    );
  }
}
