import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  void setLocale(Locale newLocale) {
    if (newLocale == _locale) return;
    _locale = newLocale;
    notifyListeners();
  }
}
