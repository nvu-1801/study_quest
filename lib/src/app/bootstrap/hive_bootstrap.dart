import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/hive_boxes.dart';
import '../../shared/data/models/user_profile_hive_model.dart';
import '../../shared/data/models/setting_hive_model.dart';
import '../../shared/data/models/quest_hive_model.dart';
import '../../shared/data/models/study_session_hive_model.dart';
import '../../shared/data/models/achievement_hive_model.dart';
import '../../shared/domain/entities/quest.dart';

/// Initialize Hive and register adapters
class HiveBootstrap {
  static Future<void> init() async {
    await Hive.initFlutter();

    // Register enum adapters
    Hive.registerAdapter(QuestTypeAdapter());
    Hive.registerAdapter(QuestStatusAdapter());

    // Register Hive adapters
    Hive.registerAdapter(UserProfileHiveModelAdapter());
    Hive.registerAdapter(SettingHiveModelAdapter());
    Hive.registerAdapter(QuestHiveModelAdapter());
    Hive.registerAdapter(StudySessionHiveModelAdapter());
    Hive.registerAdapter(AchievementHiveModelAdapter());

    // Open boxes with correct types, closing if already open with wrong type
    await _openBox<UserProfileHiveModel>(HiveBoxes.userProfile);
    await _openBox<QuestHiveModel>(HiveBoxes.quests);
    await _openBox<StudySessionHiveModel>(HiveBoxes.sessions);
    await _openBox(HiveBoxes.settings);
    await _openBox<AchievementHiveModel>(HiveBoxes.achievements);
    await _openBox(HiveBoxes.timerState);
  }

  static Future<void> _openBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box(boxName).close();
    }
    await Hive.openBox<T>(boxName);
  }

  static Future<void> reset() async {
    await Hive.deleteFromDisk();
    await init();
  }
}

/// Adapter for QuestType enum
class QuestTypeAdapter extends TypeAdapter<QuestType> {
  @override
  final int typeId = 10;

  @override
  QuestType read(BinaryReader reader) {
    return QuestType.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, QuestType obj) {
    writer.writeInt(obj.index);
  }
}

/// Adapter for QuestStatus enum
class QuestStatusAdapter extends TypeAdapter<QuestStatus> {
  @override
  final int typeId = 11;

  @override
  QuestStatus read(BinaryReader reader) {
    return QuestStatus.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, QuestStatus obj) {
    writer.writeInt(obj.index);
  }
}
