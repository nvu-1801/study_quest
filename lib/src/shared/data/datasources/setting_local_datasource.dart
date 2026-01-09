import 'package:hive/hive.dart';
import '../../../core/constants/hive_boxes.dart';
import '../models/setting_hive_model.dart';

/// Local data source for settings
class SettingLocalDataSource {
  final Box _settingBox;

  SettingLocalDataSource() : _settingBox = Hive.box(HiveBoxes.settings);

  Future<SettingHiveModel?> getSettings() async {
    final map = _settingBox.get('settings') as Map<String, dynamic>?;
    if (map == null) return null;
    return SettingHiveModel.fromMap(map);
  }

  Future<void> saveSettings(SettingHiveModel setting) async {
    await _settingBox.put('settings', setting.toMap());
  }
}
