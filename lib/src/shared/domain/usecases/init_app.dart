import '../repositories/profile_repository.dart';

/// Initialize app and create default profile if needed
class InitApp {
  final ProfileRepository repository;

  InitApp(this.repository);

  Future<void> call() async {
    final profile = await repository.getProfile();
    if (profile == null) {
      // Create default profile on first launch
      // This will be implemented when we create the repository
    }
  }
}
