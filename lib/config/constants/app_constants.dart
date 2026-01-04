/// App-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'HeatBeasts';
  static const String appVersion = '1.0.0';
  static const int appBuildNumber = 1;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Debounce Durations
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const Duration buttonDebounce = Duration(milliseconds: 300);

  // Cache Durations
  static const Duration cacheDuration = Duration(hours: 1);
  static const Duration tokenRefreshThreshold = Duration(minutes: 5);
}
