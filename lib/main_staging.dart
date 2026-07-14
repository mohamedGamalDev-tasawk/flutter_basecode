import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'core/di/injection_container.dart';
import 'core/localization/app_locales.dart';
import 'core/services/environment/environment_service.dart';
import 'core/services/hive/hive_service.dart';
import 'main.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  await initDependencies();
  getIt<EnvironmentService>().load(path: "config/env/.env.staging");
  await Firebase.initializeApp();
  await getIt<HiveService>().init();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supportedLocales,
      path: AppLocales.path,
      fallbackLocale: AppLocales.fallbackLocale,
      child: const MyApp(),
    ),
  );
}
