import '../repositories/quest_repository.dart';
import '../repositories/setting_repository.dart';

/// Refresh daily quests if needed
class RefreshDailyQuests {
  final QuestRepository questRepository;
  final SettingRepository settingRepository;

  RefreshDailyQuests(this.questRepository, this.settingRepository);

  Future<void> call(DateTime currentDate) async {
    final shouldRefresh = await settingRepository.shouldRefreshDailyQuests(
      currentDate,
    );
    if (shouldRefresh) {
      await questRepository.generateDailyQuests(currentDate);
      await settingRepository.updateLastDailyRefresh(currentDate);
    }
  }
}
