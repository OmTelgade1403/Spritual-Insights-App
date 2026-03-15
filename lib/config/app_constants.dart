// Navigation routes for the app
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String japMala = '/jap-mala';
  static const String books = '/books';
  static const String media = '/media';
  static const String sarthi = '/sarthi';
  static const String kids = '/kids';
  static const String progress = '/progress';
  static const String profile = '/profile';
}

// App constants
class AppConstants {
  // Default Jap goal
  static const int defaultJapGoal = 108;
  static const String defaultMantra = 'Hare Krishna';

  // Streaks & achievements
  static const int daysToMaintainStreak = 1;

  // Notifications
  static const int japReminderNotificationId = 1;
  static const int meditationReminderNotificationId = 2;
  static const int dailyInspirationNotificationId = 3;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);

  // Assets
  static const String appName = 'Spiritual Insights';
  static const String appVersion = '1.0.0';

  // Firebase
  static const String firebaseProjectId = 'spiritual-insights-app';

  // Collections
  static const String usersCollection = 'users';
  static const String japLogsCollection = 'jap_logs';
  static const String booksCollection = 'books';
  static const String dailyInspirationsCollection = 'daily_inspirations';
  static const String readingProgressCollection = 'reading_progress';
}
