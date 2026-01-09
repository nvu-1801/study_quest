import '../repositories/profile_repository.dart';

/// Add coins to user profile
class AddCoin {
  final ProfileRepository repository;

  AddCoin(this.repository);

  Future<void> call(int coins) async {
    await repository.updateCoins(coins);
  }
}
