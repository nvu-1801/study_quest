/// Enum for theme mode
enum ThemeMode { light, dark, system }

/// Setting entity
class Setting {
  final ThemeMode themeMode;
  final int defaultFocusMinutes;
  final int defaultBreakMinutes;
  final int dailyGoalMinutes;
  final DateTime? lastDailyRefreshDate;
  final bool soundEnabled;

  const Setting({
    this.themeMode = ThemeMode.system,
    this.defaultFocusMinutes = 25,
    this.defaultBreakMinutes = 5,
    this.dailyGoalMinutes = 25,
    this.lastDailyRefreshDate,
    this.soundEnabled = true,
  });

  /// Convert to map for easy access
  Map<String, dynamic> toMap() {
    return {
      'themeMode': themeMode.name,
      'defaultFocusMinutes': defaultFocusMinutes,
      'defaultBreakMinutes': defaultBreakMinutes,
      'dailyGoalMinutes': dailyGoalMinutes,
      'lastDailyRefreshDate': lastDailyRefreshDate?.toIso8601String(),
      'soundEnabled': soundEnabled,
    };
  }

  /// Create from map
  factory Setting.fromMap(Map<String, dynamic> map) {
    return Setting(
      themeMode: ThemeMode.values.firstWhere(
        (e) => e.name == map['themeMode'],
        orElse: () => ThemeMode.system,
      ),
      defaultFocusMinutes: map['defaultFocusMinutes'] ?? 25,
      defaultBreakMinutes: map['defaultBreakMinutes'] ?? 5,
      dailyGoalMinutes: map['dailyGoalMinutes'] ?? 25,
      lastDailyRefreshDate: map['lastDailyRefreshDate'] != null
          ? DateTime.parse(map['lastDailyRefreshDate'])
          : null,
      soundEnabled: map['soundEnabled'] ?? true,
    );
  }

  Setting copyWith({
    ThemeMode? themeMode,
    int? defaultFocusMinutes,
    int? defaultBreakMinutes,
    int? dailyGoalMinutes,
    DateTime? lastDailyRefreshDate,
    bool? soundEnabled,
  }) {
    return Setting(
      themeMode: themeMode ?? this.themeMode,
      defaultFocusMinutes: defaultFocusMinutes ?? this.defaultFocusMinutes,
      defaultBreakMinutes: defaultBreakMinutes ?? this.defaultBreakMinutes,
      dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
      lastDailyRefreshDate: lastDailyRefreshDate ?? this.lastDailyRefreshDate,
      soundEnabled: soundEnabled ?? this.soundEnabled,
    );
  }
}
