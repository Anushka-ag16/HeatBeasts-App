import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/app/bindings/app_binding.dart';
import 'package:heatbeasts/app/routes/app_pages.dart';
import 'package:heatbeasts/config/theme/dark_theme.dart';
import 'package:heatbeasts/config/theme/light_theme.dart';
import 'package:heatbeasts/config/theme/theme_controller.dart';
import 'package:heatbeasts/core/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init services before runApp
  await Get.putAsync<StorageService>(() => StorageService().init());

  // Register ThemeController
  Get.put<ThemeController>(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      return GetMaterialApp(
        title: 'HeatBeasts',
        debugShowCheckedModeBanner: false,
        theme: lightThemeData,
        darkTheme: darkThemeData,
        themeMode: themeController.themeMode.value,
        initialBinding: AppBinding(),
        initialRoute: AppPages.initial,
        getPages: AppPages.routes,
      );
    });
  }
}


