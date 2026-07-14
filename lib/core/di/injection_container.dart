import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../network/dio_client.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/logging_interceptor.dart';
import '../network/network_info.dart';
import '../services/storage/storage_service.dart';
import '../services/storage/shared_prefs_service_impl.dart';
import '../services/notifications/notification_service.dart';
import '../services/notifications/firebase_notification_service_impl.dart';
import '../services/analytics/analytics_service.dart';
import '../services/analytics/firebase_analytics_service_impl.dart';
import '../services/auth/firebase_auth_service.dart';
import '../services/auth/firebase_auth_service_impl.dart';
import '../services/hive/hive_service.dart';
import '../services/hive/hive_service_impl.dart';
import '../services/environment/environment_service.dart';
import '../services/environment/environment_service_impl.dart';

final getIt = GetIt.instance;

/// Initializes all application dependencies.
Future<void> initDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => Connectivity());

  // Services
  getIt.registerLazySingleton<StorageService>(
    () => SharedPrefsServiceImpl(getIt()),
  );
  getIt.registerLazySingleton<HiveService>(() => HiveServiceImpl());
  getIt.registerLazySingleton<EnvironmentService>(
    () => EnvironmentServiceImpl(),
  );
  getIt.registerLazySingleton<NotificationService>(
    () => FirebaseNotificationServiceImpl(),
  );
  getIt.registerLazySingleton<AnalyticsService>(
    () => FirebaseAnalyticsServiceImpl(),
  );
  getIt.registerLazySingleton<FirebaseAuthService>(
    () => FirebaseAuthServiceImpl(),
  );

  // Core Network
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));

  // Interceptors setup
  final dio = getIt<Dio>();
  final authInterceptor = AuthInterceptor(getIt());
  dio.interceptors.add(authInterceptor);
  dio.interceptors.add(LoggingInterceptor.logger);

  getIt.registerLazySingleton(() => DioClient(dio));
}
