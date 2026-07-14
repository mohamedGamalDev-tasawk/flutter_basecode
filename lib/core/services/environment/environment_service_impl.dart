import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'environment_service.dart';

/// Implementation of [EnvironmentService] using flutter_dotenv.
class EnvironmentServiceImpl implements EnvironmentService {
  @override
  void load({required String path}) {
    dotenv.load(fileName: path);
  }

  @override
  String get(String key) {
    return dotenv.env[key] ?? '';
  }

  @override
  String getOrDefault(String key, String defaultValue) {
    return dotenv.env[key] ?? defaultValue;
  }

  @override
  String get apiBaseUrl => get('API_BASE_URL');
}
