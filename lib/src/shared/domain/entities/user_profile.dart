/// User profile entity
class UserProfile {
  final String id;
  final String displayName;
  final int level;
  final int exp;
  final int coin;
  final int streak;
  final int longestStreak;
  final DateTime updatedAt;
  final DateTime createdAt;

  const UserProfile({
    required this.id,
    required this.displayName,
    this.level = 1,
    this.exp = 0,
    this.coin = 0,
    this.streak = 0,
    this.longestStreak = 0,
    required this.updatedAt,
    required this.createdAt,
  });

  /// Calculate required exp for next level
  int get expToNextLevel => level * 100;

  /// Calculate exp progress percentage
  double get expProgress => exp / expToNextLevel;

  UserProfile copyWith({
    String? id,
    String? displayName,
    int? level,
    int? exp,
    int? coin,
    int? streak,
    int? longestStreak,
    DateTime? updatedAt,
    DateTime? createdAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      level: level ?? this.level,
      exp: exp ?? this.exp,
      coin: coin ?? this.coin,
      streak: streak ?? this.streak,
      longestStreak: longestStreak ?? this.longestStreak,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
