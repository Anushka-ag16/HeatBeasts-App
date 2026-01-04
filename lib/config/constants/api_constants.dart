/// API endpoint constants
class ApiConstants {
  ApiConstants._();

  // Base URLs
  static const String baseUrl = 'https://api.heatbeasts.com';
  static const String stagingUrl = 'https://staging-api.heatbeasts.com';
  static const String devUrl = 'http://localhost:3000';

  // API Version
  static const String apiVersion = '/api/v1';

  // Full Base URL (change based on environment)
  static String get fullBaseUrl => '$baseUrl$apiVersion';

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // User Endpoints
  static const String profile = '/users/profile';
  static const String updateProfile = '/users/profile/update';
  static const String uploadAvatar = '/users/avatar';

  // Home Endpoints
  static const String liveMatches = '/matches/live';
  static const String liveStreams = '/streams/live';
  static const String tournaments = '/tournaments';
  static const String newsFeed = '/news';

  // Gaming Endpoints
  static const String arenas = '/arenas';
  static const String miniGames = '/games/mini';
  static const String leaderboard = '/leaderboard';
  static const String achievements = '/achievements';

  // Community Endpoints
  static const String blogs = '/blogs';
  static const String community = '/community';
  static const String recommendations = '/recommendations';

  // Rental Endpoints
  static const String rentals = '/rentals';
  static const String gearSetup = '/gear-setup';
}
