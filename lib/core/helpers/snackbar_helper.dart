import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';

/// Helper class for showing snackbars
class SnackbarHelper {
  SnackbarHelper._();

  /// Show a success snackbar
  static void showSuccess(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      title ?? 'Success',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color.fromRGBO(46, 204, 113, 0.9),
      colorText: Colors.white,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      duration: duration,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  /// Show an error snackbar
  static void showError(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 4),
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      title ?? 'Error',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color.fromRGBO(255, 77, 103, 0.9),
      colorText: Colors.white,
      icon: const Icon(Icons.error, color: Colors.white),
      duration: duration,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  /// Show an info snackbar
  static void showInfo(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      title ?? 'Info',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color.fromRGBO(59, 130, 246, 0.9),
      colorText: Colors.white,
      icon: const Icon(Icons.info, color: Colors.white),
      duration: duration,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  /// Show a warning snackbar
  static void showWarning(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.snackbar(
      title ?? 'Warning',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color.fromRGBO(255, 178, 44, 0.9),
      colorText: Colors.black,
      icon: const Icon(Icons.warning, color: Colors.black),
      duration: duration,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }
}
