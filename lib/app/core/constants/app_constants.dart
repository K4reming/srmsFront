/// Core constants for the SRMS application
class AppConstants {
  // API Configuration
  // Use 10.0.2.2 for Android emulator, localhost for web/desktop
  static const String _localhost = 'localhost';
  static const String _androidEmulatorHost = '10.0.2.2';
  static const String _port = '9090';

  // Get the appropriate base URL based on platform
  static String get baseUrl {
    // For now, try Android emulator host first, then localhost
    // In production, this would be your actual server URL
    return 'http://$_androidEmulatorHost:$_port/api';
  }

  // Fallback URL for testing
  static const String fallbackBaseUrl = 'http://$_localhost:$_port/api';

  static const String apiVersion = 'v1';

  // Authentication
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  static const String firstLaunchKey = 'first_launch';

  // User Roles
  static const String studentRole = 'STUDENT';
  static const String teacherRole = 'TEACHER';
  static const String adminRole = 'ADMIN';
  static const String parentRole = 'PARENT';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}
