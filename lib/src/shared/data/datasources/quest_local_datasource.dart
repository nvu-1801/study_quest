import 'package:hive/hive.dart';
import '../../../core/constants/hive_boxes.dart';
import '../models/quest_hive_model.dart';

/// Local data source for quests
class QuestLocalDataSource {
  final Box<QuestHiveModel> _questBox;

  QuestLocalDataSource()
    : _questBox = Hive.box<QuestHiveModel>(HiveBoxes.quests);

  Future<List<QuestHiveModel>> getQuestsByDate(DateTime date) async {
    final dateKey = date.toIso8601String().split('T').first;
    return _questBox.values.where((quest) {
      final questDateKey = quest.date.toIso8601String().split('T').first;
      return questDateKey == dateKey;
    }).toList();
  }

  Future<void> saveQuest(QuestHiveModel quest) async {
    await _questBox.put(quest.id, quest);
  }

  Future<void> deleteQuest(String id) async {
    await _questBox.delete(id);
  }

  Future<List<QuestHiveModel>> getAllQuests() async {
    return _questBox.values.toList();
  }
}
