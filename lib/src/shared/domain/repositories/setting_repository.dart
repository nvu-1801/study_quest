import '../entities/setting.dart';

/// Setting repository interface
abstract class SettingRepository {
  Future<Setting> getSettings();
  Future<void> saveSettings(Setting setting);
  Future<void> updateLastDailyRefresh(DateTime date);
  Future<bool> shouldRefreshDailyQuests(DateTime currentDate);
}
