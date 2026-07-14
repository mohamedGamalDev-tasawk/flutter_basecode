import 'package:shared_preferences/shared_preferences.dart';
import 'storage_service.dart';

/// Storage implementation using SharedPreferences.
class SharedPrefsServiceImpl implements StorageService {
  final SharedPreferences _prefs;

  SharedPrefsServiceImpl(this._prefs);

  @override
  Future<void> saveString(String key, String value) async =>
      await _prefs.setString(key, value);

  @override
  Future<String?> getString(String key) async => _prefs.getString(key);

  @override
  Future<void> saveBool(String key, bool value) async =>
      await _prefs.setBool(key, value);

  @override
  Future<bool?> getBool(String key) async => _prefs.getBool(key);

  @override
  Future<void> remove(String key) async => await _prefs.remove(key);

  @override
  Future<void> clear() async => await _prefs.clear();
}
