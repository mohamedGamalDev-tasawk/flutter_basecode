import 'package:hive_flutter/hive_flutter.dart';
import 'hive_service.dart';

/// Hive box name constants.
class HiveBoxes {
  static const String userBox = 'userBox';
  static const String settingsBox = 'settingsBox';
}

/// Hive implementation of [HiveService].
class HiveServiceImpl implements HiveService {
  @override
  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(HiveBoxes.userBox);
    await Hive.openBox(HiveBoxes.settingsBox);
  }

  @override
  Future<void> put<T>(String boxName, String key, T value) async {
    final box = Hive.box(boxName);
    await box.put(key, value);
  }

  @override
  T? get<T>(String boxName, String key) {
    final box = Hive.box(boxName);
    return box.get(key) as T?;
  }

  @override
  Future<void> delete(String boxName, String key) async {
    final box = Hive.box(boxName);
    await box.delete(key);
  }

  @override
  Future<void> clearBox(String boxName) async {
    final box = Hive.box(boxName);
    await box.clear();
  }

  @override
  bool isBoxOpen(String boxName) {
    return Hive.isBoxOpen(boxName);
  }
}
