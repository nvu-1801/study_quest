import 'package:hive/hive.dart';
import '../../domain/entities/quest.dart';

part 'quest_hive_model.g.dart';

/// Hive model for quest
@HiveType(typeId: 2)
class QuestHiveModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final QuestType type;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final int targetValue;

  @HiveField(5)
  final int currentValue;

  @HiveField(6)
  final int rewardExp;

  @HiveField(7)
  final int rewardCoin;

  @HiveField(8)
  final QuestStatus status;

  @HiveField(9)
  final DateTime date;

  @HiveField(10)
  final DateTime createdAt;

  QuestHiveModel({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.targetValue,
    this.currentValue = 0,
    required this.rewardExp,
    required this.rewardCoin,
    this.status = QuestStatus.pending,
    required this.date,
    required this.createdAt,
  });

  /// Check if quest is completed
  bool get isCompleted => status == QuestStatus.completed;

  /// Calculate progress percentage
  double get progress => targetValue > 0 ? currentValue / targetValue : 0.0;

  /// Mark as completed
  QuestHiveModel markCompleted() {
    return QuestHiveModel(
      id: id,
      type: type,
      title: title,
      description: description,
      targetValue: targetValue,
      currentValue: targetValue,
      rewardExp: rewardExp,
      rewardCoin: rewardCoin,
      status: QuestStatus.completed,
      date: date,
      createdAt: createdAt,
    );
  }
}
