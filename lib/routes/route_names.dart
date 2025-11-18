class RouteNames {
  // Main Routes
  static const String splash = '/';
  static const String home = '/home';

  // Reminder Routes
  static const String remindersList = '/reminders';
  static const String createReminder = 'create-reminder';
  static const String createReminderRelative = 'create-reminder';
  static const String reminderDetail = 'reminder-detail';
  static const String reminderDetailRelative = 'reminder';
  static const String login = '/login';
  static const String signUp = '/signup';
  // Other Main Routes
  static const String statistics = '/statistics';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // Navigation Helpers
  static String createReminderWithType(String? type) {
    if (type != null) {
      return '$home/$createReminderRelative?type=$type';
    }
    return '$home/$createReminderRelative';
  }

  static String reminderDetailPath(String id) {
    return '$home/reminder/$id';
  }
}
