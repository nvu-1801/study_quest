import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_local_datasource.dart';
import '../models/user_profile_hive_model.dart';

/// Implementation of profile repository
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource dataSource;

  ProfileRepositoryImpl(this.dataSource);

  @override
  Future<UserProfile?> getProfile() async {
    var model = await dataSource.getProfile();
    if (model == null) {
      // Auto-create default profile (EC-1)
      final now = DateTime.now();
      final defaultProfile = UserProfile(
        id: 'local_user',
        displayName: 'Study Warrior',
        level: 1,
        exp: 0,
        coin: 0,
        streak: 0,
        longestStreak: 0,
        updatedAt: now,
        createdAt: now,
      );
      await saveProfile(defaultProfile);
      model = UserProfileHiveModel.fromEntity(defaultProfile);
      print(
        '🔧 DEBUG: Auto-created default profile: ${defaultProfile.displayName}',
      );
    }
    final profile = model.toEntity();
    print(
      '🔧 DEBUG: Loaded profile - Level: ${profile.level}, Exp: ${profile.exp}, Coins: ${profile.coin}, Streak: ${profile.streak}',
    );
    return profile;
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final model = UserProfileHiveModel.fromEntity(profile);
    await dataSource.saveProfile(model);
    print(
      '🔧 DEBUG: Saved profile - Level: ${profile.level}, Exp: ${profile.exp}, Coins: ${profile.coin}, Streak: ${profile.streak}',
    );
  }

  @override
  Future<void> updateExp(int exp) async {
    final profile = await getProfile();
    if (profile == null) return;

    final newExp = profile.exp + exp;
    final newLevel = (newExp ~/ 100) + 1;
    final levelUp = newLevel > profile.level;
    final coinBonus = levelUp ? 20 : 0;

    print(
      '🔧 DEBUG: Updating EXP - Added: $exp, New EXP: $newExp, New Level: $newLevel, Level Up: $levelUp, Coin Bonus: $coinBonus',
    );

    await saveProfile(
      profile.copyWith(
        exp: newExp,
        level: newLevel,
        coin: profile.coin + coinBonus,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> updateCoins(int coins) async {
    final profile = await getProfile();
    if (profile == null) return;

    print(
      '🔧 DEBUG: Updating Coins - Added: $coins, New Total: ${profile.coin + coins}',
    );

    await saveProfile(
      profile.copyWith(coin: profile.coin + coins, updatedAt: DateTime.now()),
    );
  }

  @override
  Future<void> updateStreak(int newStreak) async {
    final profile = await getProfile();
    if (profile == null) return;

    final longestStreak = newStreak > profile.longestStreak
        ? newStreak
        : profile.longestStreak;

    print(
      '🔧 DEBUG: Updating Streak - New Streak: $newStreak, Longest Streak: $longestStreak',
    );

    await saveProfile(
      profile.copyWith(
        streak: newStreak,
        longestStreak: longestStreak,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> resetProfile() async {
    await dataSource.deleteProfile();
  }
}
