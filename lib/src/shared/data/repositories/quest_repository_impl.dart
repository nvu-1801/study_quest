import '../../../core/constants/quest_templates.dart';
import '../../domain/entities/quest.dart';
import '../../domain/repositories/quest_repository.dart';
import '../datasources/quest_local_datasource.dart';
import '../models/quest_hive_model.dart';

/// Implementation of quest repository
class QuestRepositoryImpl implements QuestRepository {
  final QuestLocalDataSource dataSource;

  QuestRepositoryImpl(this.dataSource);

  @override
  Future<List<Quest>> getDailyQuests(DateTime date) async {
    final models = await dataSource.getQuestsByDate(date);
    return models.map((model) => _modelToEntity(model)).toList();
  }

  @override
  Future<void> saveQuest(Quest quest) async {
    final model = _entityToModel(quest);
    await dataSource.saveQuest(model);
  }

  @override
  Future<void> updateQuest(Quest quest) async {
    final model = _entityToModel(quest);
    await dataSource.saveQuest(model);
  }

  @override
  Future<void> deleteQuest(String id) async {
    await dataSource.deleteQuest(id);
  }

  @override
  Future<void> generateDailyQuests(DateTime date) async {
    final existingQuests = await getDailyQuests(date);
    if (existingQuests.isNotEmpty) {
      print(
        '🔧 DEBUG: Daily quests already exist for ${date.toIso8601String().split('T').first}, skipping generation',
      );
      return; // Already generated
    }

    final templates = QuestTemplates.getRandomDailyTemplates();
    print(
      '🔧 DEBUG: Generating ${templates.length} daily quests for ${date.toIso8601String().split('T').first}',
    );
    for (final template in templates) {
      final quest = Quest.fromTemplate(template, date);
      await saveQuest(quest);
      print(
        '🔧 DEBUG: Generated quest: ${quest.title} (${quest.type}) - Reward: ${quest.rewardExp} EXP, ${quest.rewardCoin} Coins',
      );
    }
  }

  @override
  Future<void> markQuestCompleted(String id) async {
    final allQuests = await dataSource.getAllQuests();
    final questModel = allQuests.firstWhere((q) => q.id == id);
    final completedQuest = questModel.markCompleted();
    await dataSource.saveQuest(completedQuest);
  }

  @override
  Future<List<Quest>> getWeeklyQuests(DateTime weekStart) async {
    final weekEnd = weekStart.add(const Duration(days: 6));
    final allQuests = await dataSource.getAllQuests();
    final weeklyModels = allQuests.where((quest) {
      return quest.date.isAfter(weekStart.subtract(const Duration(days: 1))) &&
          quest.date.isBefore(weekEnd.add(const Duration(days: 1)));
    }).toList();
    return weeklyModels.map((model) => _modelToEntity(model)).toList();
  }

  @override
  Future<double> getCompletionRate(DateTime start, DateTime end) async {
    final allQuests = await dataSource.getAllQuests();
    final periodQuests = allQuests.where((quest) {
      return quest.date.isAfter(start.subtract(const Duration(days: 1))) &&
          quest.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();

    if (periodQuests.isEmpty) return 0.0;

    final completedCount = periodQuests
        .where((quest) => quest.isCompleted)
        .length;
    return completedCount / periodQuests.length;
  }

  Quest _modelToEntity(QuestHiveModel model) {
    return Quest(
      id: model.id,
      type: model.type,
      title: model.title,
      description: model.description,
      targetValue: model.targetValue,
      currentValue: model.currentValue,
      rewardExp: model.rewardExp,
      rewardCoin: model.rewardCoin,
      status: model.status,
      date: model.date,
      createdAt: model.createdAt,
    );
  }

  QuestHiveModel _entityToModel(Quest entity) {
    return QuestHiveModel(
      id: entity.id,
      type: entity.type,
      title: entity.title,
      description: entity.description,
      targetValue: entity.targetValue,
      currentValue: entity.currentValue,
      rewardExp: entity.rewardExp,
      rewardCoin: entity.rewardCoin,
      status: entity.status,
      date: entity.date,
      createdAt: entity.createdAt,
    );
  }
}
