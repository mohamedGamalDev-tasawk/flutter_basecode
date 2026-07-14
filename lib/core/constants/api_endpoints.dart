import '../di/injection_container.dart';
import '../services/environment/environment_service.dart';

/// Centralized API endpoint paths and base URLs.
class ApiEndpoints {
  static String get baseUrl => getIt<EnvironmentService>().apiBaseUrl;
  static const String login = '/auth/login';
  static const String register = '/auth/register';
}
