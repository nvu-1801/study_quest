/// Application-wide constants
class AppConstants {
  // App info
  static const String appName = 'Study Quest';
  static const String appVersion = '1.0.0';

  // Gamification
  static const int expPerQuest = 50;
  static const int coinsPerQuest = 10;
  static const int expPerMinute = 2;
  static const int levelUpExp = 100;

  // Timer presets (in minutes)
  static const List<int> timerPresets = [25, 45, 60, 90];
  static const int defaultTimerMinutes = 25;
  static const int breakMinutes = 5;

  // Streak
  static const int maxStreakDays = 365;
}
