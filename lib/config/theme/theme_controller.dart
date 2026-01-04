import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/core/services/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storage = Get.find();

  final Rx<ThemeMode> themeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    final stored = _storage.getThemeMode(); // e.g. 'light' / 'dark' / 'system'
    switch (stored) {
      case 'light':
        themeMode.value = ThemeMode.light;
        break;
      case 'dark':
        themeMode.value = ThemeMode.dark;
        break;
      default:
        themeMode.value = ThemeMode.system;
    }
  }

  void setThemeMode(ThemeMode mode) {
    themeMode.value = mode;
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    _storage.saveThemeMode(value);
  }
}
