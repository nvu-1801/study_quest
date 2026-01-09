import '../repositories/profile_repository.dart';

/// Update user streak
class UpdateStreak {
  final ProfileRepository repository;

  UpdateStreak(this.repository);

  Future<void> call(int newStreak) async {
    await repository.updateStreak(newStreak);
  }
}
