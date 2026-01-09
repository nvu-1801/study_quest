import '../../../core/constants/quest_templates.dart';

/// Enum for quest type
enum QuestType { studyTime, sessionCount, streak, dailyLogin }

/// Enum for quest status
enum QuestStatus { pending, completed }

/// Quest entity
class Quest {
  final String id;
  final QuestType type;
  final String title;
  final String description;
  final int targetValue;
  final int currentValue;
  final int rewardExp;
  final int rewardCoin;
  final QuestStatus status;
  final DateTime date;
  final DateTime createdAt;

  const Quest({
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

  /// Get target progress (alias for targetValue)
  int get targetProgress => targetValue;

  /// Get current progress (alias for currentValue)
  int get currentProgress => currentValue;

  /// Get EXP reward
  int get expReward => rewardExp;

  /// Get coin reward
  int get coinReward => rewardCoin;

  /// Mark as completed
  Quest markCompleted() {
    return Quest(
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

  /// Create from template
  factory Quest.fromTemplate(QuestTemplate template, DateTime date) {
    return Quest(
      id: '${template.type.name}_${date.toIso8601String().split('T').first}',
      type: template.type,
      title: template.title,
      description: template.description,
      targetValue: template.targetValue,
      rewardExp: template.rewardExp,
      rewardCoin: template.rewardCoin,
      date: date,
      createdAt: DateTime.now(),
    );
  }
}
