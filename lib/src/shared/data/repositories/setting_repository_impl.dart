import '../../../core/utils/date_key.dart';
import '../../domain/entities/setting.dart';
import '../../domain/repositories/setting_repository.dart';
import '../datasources/setting_local_datasource.dart';
import '../models/setting_hive_model.dart';

/// Implementation of setting repository
class SettingRepositoryImpl implements SettingRepository {
  final SettingLocalDataSource dataSource;

  SettingRepositoryImpl(this.dataSource);

  @override
  Future<Setting> getSettings() async {
    final model = await dataSource.getSettings();
    if (model == null) {
      // Return default settings
      return const Setting();
    }
    return _modelToEntity(model);
  }

  @override
  Future<void> saveSettings(Setting setting) async {
    final model = _entityToModel(setting);
    await dataSource.saveSettings(model);
  }

  @override
  Future<void> updateLastDailyRefresh(DateTime date) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(
      lastDailyRefreshDate: date,
    );
    await saveSettings(updatedSettings);
  }

  @override
  Future<bool> shouldRefreshDailyQuests(DateTime currentDate) async {
    final settings = await getSettings();
    final lastRefresh = settings.lastDailyRefreshDate;

    if (lastRefresh == null) return true;

    // Check if it's a new day (EC-4: based on date-only)
    return !DateKey.isSameDay(currentDate, lastRefresh);
  }

  Setting _modelToEntity(SettingHiveModel model) {
    return Setting(
      themeMode: model.themeMode,
      defaultFocusMinutes: model.defaultFocusMinutes,
      defaultBreakMinutes: model.defaultBreakMinutes,
      dailyGoalMinutes: model.dailyGoalMinutes,
      lastDailyRefreshDate: model.lastDailyRefreshDate,
      soundEnabled: model.soundEnabled,
    );
  }

  SettingHiveModel _entityToModel(Setting entity) {
    return SettingHiveModel(
      themeMode: entity.themeMode,
      defaultFocusMinutes: entity.defaultFocusMinutes,
      defaultBreakMinutes: entity.defaultBreakMinutes,
      dailyGoalMinutes: entity.dailyGoalMinutes,
      lastDailyRefreshDate: entity.lastDailyRefreshDate,
      soundEnabled: entity.soundEnabled,
    );
  }
}
