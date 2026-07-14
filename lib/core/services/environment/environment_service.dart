/// Contract for accessing environment variables.
abstract class EnvironmentService {
  void load({required String path});
  String get(String key);
  String getOrDefault(String key, String defaultValue);
  String get apiBaseUrl;
}
