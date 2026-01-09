import '../repositories/profile_repository.dart';

/// Add experience points to user profile
class AddExp {
  final ProfileRepository repository;

  AddExp(this.repository);

  Future<void> call(int exp) async {
    await repository.updateExp(exp);
  }
}
