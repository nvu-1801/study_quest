import '../../shared/domain/entities/quest.dart';

/// Quest template for generating daily quests
class QuestTemplate {
  final QuestType type;
  final String title;
  final String description;
  final int targetValue;
  final int rewardExp;
  final int rewardCoin;

  const QuestTemplate({
    required this.type,
    required this.title,
    required this.description,
    required this.targetValue,
    required this.rewardExp,
    required this.rewardCoin,
  });
}

/// Predefined quest templates
class QuestTemplates {
  static const List<QuestTemplate> dailyTemplates = [
    QuestTemplate(
      type: QuestType.studyTime,
      title: 'Focus 25 minutes',
      description: 'Complete a focused study session',
      targetValue: 25,
      rewardExp: 20,
      rewardCoin: 10,
    ),
    QuestTemplate(
      type: QuestType.sessionCount,
      title: 'Complete 3 sessions',
      description: 'Finish 3 study sessions',
      targetValue: 3,
      rewardExp: 15,
      rewardCoin: 8,
    ),
    QuestTemplate(
      type: QuestType.streak,
      title: 'Maintain 3 day streak',
      description: 'Keep your study streak for 3 days',
      targetValue: 3,
      rewardExp: 25,
      rewardCoin: 15,
    ),
    QuestTemplate(
      type: QuestType.dailyLogin,
      title: 'Daily login',
      description: 'Log in to the app today',
      targetValue: 1,
      rewardExp: 5,
      rewardCoin: 2,
    ),
  ];

  /// Get random templates for daily quests (3-5 quests)
  static List<QuestTemplate> getRandomDailyTemplates() {
    final templates = List<QuestTemplate>.from(dailyTemplates);
    templates.shuffle();
    return templates.take(4).toList(); // Return 4 random quests
  }
}
