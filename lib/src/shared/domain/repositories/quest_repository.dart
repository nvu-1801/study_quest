import '../entities/quest.dart';

/// Quest repository interface
abstract class QuestRepository {
  Future<List<Quest>> getDailyQuests(DateTime date);
  Future<void> saveQuest(Quest quest);
  Future<void> updateQuest(Quest quest);
  Future<void> deleteQuest(String id);
  Future<void> generateDailyQuests(DateTime date);
  Future<void> markQuestCompleted(String id);
  Future<List<Quest>> getWeeklyQuests(DateTime weekStart);
  Future<double> getCompletionRate(DateTime start, DateTime end);
}
