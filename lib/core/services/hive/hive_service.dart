/// Contract for Hive local database operations.
abstract class HiveService {
  Future<void> init();
  Future<void> put<T>(String boxName, String key, T value);
  T? get<T>(String boxName, String key);
  Future<void> delete(String boxName, String key);
  Future<void> clearBox(String boxName);
  bool isBoxOpen(String boxName);
}
