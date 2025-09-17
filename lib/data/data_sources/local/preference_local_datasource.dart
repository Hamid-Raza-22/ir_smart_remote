import 'package:get_storage/get_storage.dart';

abstract class PreferenceLocalDataSource {
  Future<void> saveThemeMode(String themeMode);
  Future<String?> getThemeMode();
  Future<void> saveLastUsedDeviceId(String deviceId);
  Future<String?> getLastUsedDeviceId();
}

class PreferenceLocalDataSourceImpl implements PreferenceLocalDataSource {
  final GetStorage storage;

  PreferenceLocalDataSourceImpl({required this.storage});

  @override
  Future<void> saveThemeMode(String themeMode) async {
    await storage.write('theme_mode', themeMode);
  }

  @override
  Future<String?> getThemeMode() async {
    return storage.read('theme_mode');
  }

  @override
  Future<void> saveLastUsedDeviceId(String deviceId) async {
    await storage.write('last_device_id', deviceId);
  }

  @override
  Future<String?> getLastUsedDeviceId() async {
    return storage.read('last_device_id');
  }
}