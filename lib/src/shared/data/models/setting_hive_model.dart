import 'package:hive/hive.dart';
import '../../domain/entities/setting.dart';

part 'setting_hive_model.g.dart';

/// Hive model for app settings
@HiveType(typeId: 1)
class SettingHiveModel extends HiveObject {
  @HiveField(0)
  final ThemeMode themeMode;

  @HiveField(1)
  final int defaultFocusMinutes;

  @HiveField(2)
  final int defaultBreakMinutes;

  @HiveField(3)
  final int dailyGoalMinutes;

  @HiveField(4)
  final DateTime? lastDailyRefreshDate;

  @HiveField(5)
  final bool soundEnabled;

  SettingHiveModel({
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
  factory SettingHiveModel.fromMap(Map<String, dynamic> map) {
    return SettingHiveModel(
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
}
