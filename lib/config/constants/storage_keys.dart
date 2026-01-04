/// Storage key constants for local storage
class StorageKeys {
  StorageKeys._();

  // Theme
  static const String themeMode = 'theme_mode';

  // Authentication
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';

  // User
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userAvatar = 'user_avatar';
  static const String userProfile = 'user_profile';

  // Onboarding
  static const String onboardingDone = 'onboarding_done';
  static const String firstLaunch = 'first_launch';

  // Settings
  static const String notificationsEnabled = 'notifications_enabled';
  static const String soundEnabled = 'sound_enabled';
  static const String language = 'language';

  // Cache
  static const String lastSyncTime = 'last_sync_time';
  static const String cachedTournaments = 'cached_tournaments';
  static const String cachedNews = 'cached_news';
}
