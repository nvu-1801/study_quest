/// Dashboard state entity
class DashboardState {
  final int level;
  final int currentExp;
  final int expToNextLevel;
  final int coins;
  final int streak;
  final int todayMinutes;
  final int todayQuests;

  const DashboardState({
    required this.level,
    required this.currentExp,
    required this.expToNextLevel,
    required this.coins,
    required this.streak,
    required this.todayMinutes,
    required this.todayQuests,
  });

  double get expProgress => currentExp / expToNextLevel;
}
