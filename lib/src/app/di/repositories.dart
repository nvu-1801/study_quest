/// Repository instances container
/// Note: Using Riverpod for dependency injection, so instances are managed by providers
class Repositories {
  // Repositories are now managed by Riverpod providers in providers.dart
  // static final profileRepository = ProfileRepositoryImpl(...);
  // static final questRepository = QuestRepositoryImpl(...);
  // static final settingRepository = SettingRepositoryImpl(...);
  // static final studySessionRepository = StudySessionRepositoryImpl(...);

  static void dispose() {
    // Clean up repositories if needed
  }
}
