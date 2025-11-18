// lib4/core/config/app_config.dart
class AppConfig {
  // App Information
  static const String appName = 'ReminderApp';
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';

  // API Configuration (if needed in future)
  static const String apiBaseUrl = 'https://api.example.com';
  static const int apiTimeoutSeconds = 30;

  // Firebase Configuration
  static const bool enableCrashlytics = true;
  static const bool enableAnalytics = true;

  // Notification Configuration
  static const String notificationChannelId = 'reminder_notifications';
  static const String notificationChannelName = 'Reminder Notifications';
  static const String notificationChannelDescription =
      'Notifications for reminders';

  // Local Storage Keys
  static const String userPrefsKey = 'user_preferences';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String notificationSettingsKey = 'notification_settings';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Date & Time Formats
  static const String dateFormat = 'MMM d, y';
  static const String timeFormat = 'h:mm a';
  static const String dateTimeFormat = 'MMM d, y - h:mm a';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 500;
  static const int maxTagsCount = 10;

  // Reminder Settings
  static const List<int> notificationAdvanceOptions = [
    5, // 5 minutes
    15, // 15 minutes
    30, // 30 minutes
    60, // 1 hour
    120, // 2 hours
    1440, // 1 day
  ];

  // UI Configuration
  static const Duration splashScreenDuration = Duration(seconds: 2);
  static const Duration snackbarDuration = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 300);

  // Feature Flags
  static const bool enableBiometricAuth = true;
  static const bool enableDarkMode = true;
  static const bool enableMultiLanguage = false;
  static const bool enableCloudSync = true;

  // Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 24);
  static const int maxCacheSize = 100; // MB

  // Development
  static const bool isDebugMode = true;
  static const bool enableLogging = true;
}
