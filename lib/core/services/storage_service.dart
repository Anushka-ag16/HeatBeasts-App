import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  late GetStorage _box;

  /// Call this in main() before runApp:
  /// Get.putAsync<StorageService>(() => StorageService().init());
  Future<StorageService> init() async {
    await GetStorage.init();
    _box = GetStorage();
    return this;
  }

  // --------------- Keys ---------------

  static const String _keyThemeMode = 'theme_mode';        // 'light' | 'dark' | 'system'
  static const String _keyAccessToken = 'access_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUserId = 'user_id';
  static const String _keyOnboardingDone = 'onboarding_done';

  // --------------- Theme mode ---------------

  Future<void> saveThemeMode(String theme) async {
    await _box.write(_keyThemeMode, theme);
  }

  String? getThemeMode() {
    return _box.read<String>(_keyThemeMode);
  }

  // --------------- Auth tokens ---------------

  Future<void> saveAccessToken(String token) async {
    await _box.write(_keyAccessToken, token);
  }

  String? getAccessToken() {
    return _box.read<String>(_keyAccessToken);
  }

  Future<void> saveRefreshToken(String token) async {
    await _box.write(_keyRefreshToken, token);
  }

  String? getRefreshToken() {
    return _box.read<String>(_keyRefreshToken);
  }

  Future<void> clearTokens() async {
    await _box.remove(_keyAccessToken);
    await _box.remove(_keyRefreshToken);
  }

  // --------------- User + onboarding ---------------

  Future<void> saveUserId(String id) async {
    await _box.write(_keyUserId, id);
  }

  String? getUserId() {
    return _box.read<String>(_keyUserId);
  }

  Future<void> setOnboardingDone(bool done) async {
    await _box.write(_keyOnboardingDone, done);
  }

  bool getOnboardingDone() {
    return _box.read<bool>(_keyOnboardingDone) ?? false;
  }

  // --------------- Generic helpers ---------------

  Future<void> write(String key, dynamic value) async {
    await _box.write(key, value);
  }

  T? read<T>(String key) {
    return _box.read<T>(key);
  }

  Future<void> remove(String key) async {
    await _box.remove(key);
  }

  Future<void> clear() async {
    await _box.erase();
  }
}
