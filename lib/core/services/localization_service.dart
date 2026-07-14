import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

/// Helper wrapper over easy_localization.
class LocalizationService {
  static void setLocale(BuildContext context, Locale locale) {
    context.setLocale(locale);
  }

  static Locale getCurrentLocale(BuildContext context) {
    return context.locale;
  }
}
