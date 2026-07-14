import 'package:flutter/material.dart';

/// Constants for application localization setup.
class AppLocales {
  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ar'),
    Locale('fr'),
  ];
  static const Locale fallbackLocale = Locale('en');
  static const String path = 'assets/translations';
}
