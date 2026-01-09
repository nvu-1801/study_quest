import 'package:hive/hive.dart';
import '../../domain/entities/user_profile.dart';

part 'user_profile_hive_model.g.dart';

/// Hive model for user profile
@HiveType(typeId: 0)
class UserProfileHiveModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String displayName;

  @HiveField(2)
  final int level;

  @HiveField(3)
  final int exp;

  @HiveField(4)
  final int coin;

  @HiveField(5)
  final int streak;

  @HiveField(6)
  final int longestStreak;

  @HiveField(7)
  final DateTime updatedAt;

  @HiveField(8)
  final DateTime createdAt;

  UserProfileHiveModel({
    required this.id,
    required this.displayName,
    required this.level,
    required this.exp,
    required this.coin,
    required this.streak,
    required this.longestStreak,
    required this.updatedAt,
    required this.createdAt,
  });

  /// Convert to domain entity
  UserProfile toEntity() {
    return UserProfile(
      id: id,
      displayName: displayName,
      level: level,
      exp: exp,
      coin: coin,
      streak: streak,
      longestStreak: longestStreak,
      updatedAt: updatedAt,
      createdAt: createdAt,
    );
  }

  /// Create from domain entity
  factory UserProfileHiveModel.fromEntity(UserProfile entity) {
    return UserProfileHiveModel(
      id: entity.id,
      displayName: entity.displayName,
      level: entity.level,
      exp: entity.exp,
      coin: entity.coin,
      streak: entity.streak,
      longestStreak: entity.longestStreak,
      updatedAt: entity.updatedAt,
      createdAt: entity.createdAt,
    );
  }
}
