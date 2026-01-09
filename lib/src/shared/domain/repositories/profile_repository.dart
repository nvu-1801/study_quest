import '../entities/user_profile.dart';

/// Profile repository interface
abstract class ProfileRepository {
  Future<UserProfile?> getProfile();
  Future<void> saveProfile(UserProfile profile);
  Future<void> updateExp(int exp);
  Future<void> updateCoins(int coins);
  Future<void> updateStreak(int newStreak);
  Future<void> resetProfile();
}
