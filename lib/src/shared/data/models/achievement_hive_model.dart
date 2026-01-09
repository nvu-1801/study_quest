import 'package:hive/hive.dart';

part 'achievement_hive_model.g.dart';

/// Hive model for achievement
@HiveType(typeId: 4)
class AchievementHiveModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String code;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final DateTime? unlockedAt;

  AchievementHiveModel({
    required this.id,
    required this.code,
    required this.title,
    this.unlockedAt,
  });

  /// Check if achievement is unlocked
  bool get isUnlocked => unlockedAt != null;

  /// Unlock achievement
  AchievementHiveModel unlock(DateTime time) {
    return AchievementHiveModel(
      id: id,
      code: code,
      title: title,
      unlockedAt: time,
    );
  }
}
