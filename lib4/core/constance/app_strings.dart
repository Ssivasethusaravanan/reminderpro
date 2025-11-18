// lib4/core/constants/app_strings.dart
class AppStrings {
  // App
  static const String appName = 'ReminderApp';

  // Auth
  static const String login = 'Login';
  static const String reminderAdded = 'RemainderAdded';

  static const String signup = 'Sign Up';
  static const String signout = 'Sign Out';
  static const String forgotPassword = 'Forgot Password?';
  static const String resetPassword = 'Reset Password';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';
  static const String dontHaveAccount = "Don't have an account?";
  static const String alreadyHaveAccount = 'Already have an account?';

  // Reminders
  static const String createReminder = 'Create Reminder';
  static const String editReminder = 'Edit Reminder';
  static const String deleteReminder = 'Delete Reminder';
  static const String reminderTitle = 'Reminder Title';
  static const String reminderDescription = 'Description';
  static const String selectDateTime = 'Select Date & Time';
  static const String priority = 'Priority';
  static const String category = 'Category';
  static const String tags = 'Tags';

  // Priority
  static const String highPriority = 'High';
  static const String mediumPriority = 'Medium';
  static const String lowPriority = 'Low';

  // Category
  static const String workCategory = 'Work';
  static const String personalCategory = 'Personal';
  static const String healthCategory = 'Health';
  static const String financeCategory = 'Finance';
  static const String shoppingCategory = 'Shopping';
  static const String otherCategory = 'Other';

  // Status
  static const String pending = 'Pending';
  static const String completed = 'Completed';
  static const String overdue = 'Overdue';

  // Messages
  static const String loginSuccess = 'Login successful';
  static const String signupSuccess = 'Account created successfully';
  static const String reminderCreated = 'Reminder created successfully';
  static const String reminderUpdated = 'Reminder updated successfully';
  static const String reminderDeleted = 'Reminder deleted successfully';
  static const String reminderCompleted = 'Reminder marked as completed';
  static const String passwordResetSent = 'Password reset email sent';

  // Errors
  static const String errorOccurred = 'An error occurred';
  static const String invalidEmail = 'Invalid email address';
  static const String invalidPassword =
      'Password must be at least 6 characters';
  static const String passwordMismatch = 'Passwords do not match';
  static const String emailAlreadyInUse = 'Email is already in use';
  static const String userNotFound = 'User not found';
  static const String wrongPassword = 'Wrong password';
  static const String weakPassword = 'Password is too weak';
  static const String networkError =
      'Network error. Please check your connection';

  // Empty States
  static const String noReminders = 'No reminders yet';
  static const String noRemindersDescription =
      'Create your first reminder to get started';
  static const String noPendingReminders = 'No pending reminders';
  static const String noCompletedReminders = 'No completed reminders';
  static const String noOverdueReminders = 'No overdue reminders';

  // Buttons
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String submit = 'Submit';
  static const String ok = 'OK';
  static const String yes = 'Yes';
  static const String no = 'No';

  // Navigation
  static const String home = 'Home';
  static const String profile = 'Profile';
  static const String settings = 'Settings';

  // Settings
  static const String notifications = 'Notifications';
  static const String enableNotifications = 'Enable Notifications';
  static const String sound = 'Sound';
  static const String vibration = 'Vibration';
  static const String theme = 'Theme';
  static const String language = 'Language';
  static const String about = 'About';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';
}
