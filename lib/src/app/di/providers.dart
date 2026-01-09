import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/data/datasources/profile_local_datasource.dart';
import '../../shared/data/datasources/quest_local_datasource.dart';
import '../../shared/data/datasources/setting_local_datasource.dart';
import '../../shared/data/datasources/study_session_local_datasource.dart';
import '../../shared/data/repositories/profile_repository_impl.dart';
import '../../shared/data/repositories/quest_repository_impl.dart';
import '../../shared/data/repositories/setting_repository_impl.dart';
import '../../shared/data/repositories/study_session_repository_impl.dart';
import '../../shared/domain/repositories/profile_repository.dart';
import '../../shared/domain/repositories/quest_repository.dart';
import '../../shared/domain/repositories/setting_repository.dart';
import '../../shared/domain/repositories/study_session_repository.dart';
import '../../shared/presentation/controllers/profile_controller.dart';

/// Provider instances container
class Providers {
  // Data sources
  static final profileDataSourceProvider = Provider<ProfileLocalDataSource>((
    ref,
  ) {
    return ProfileLocalDataSource();
  });

  static final questDataSourceProvider = Provider<QuestLocalDataSource>((ref) {
    return QuestLocalDataSource();
  });

  static final settingDataSourceProvider = Provider<SettingLocalDataSource>((
    ref,
  ) {
    return SettingLocalDataSource();
  });

  static final studySessionDataSourceProvider =
      Provider<StudySessionLocalDataSource>((ref) {
        return StudySessionLocalDataSource();
      });

  // Repositories
  static final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
    final dataSource = ref.watch(profileDataSourceProvider);
    return ProfileRepositoryImpl(dataSource);
  });

  static final questRepositoryProvider = Provider<QuestRepository>((ref) {
    final dataSource = ref.watch(questDataSourceProvider);
    return QuestRepositoryImpl(dataSource);
  });

  static final settingRepositoryProvider = Provider<SettingRepository>((ref) {
    final dataSource = ref.watch(settingDataSourceProvider);
    return SettingRepositoryImpl(dataSource);
  });

  static final studySessionRepositoryProvider =
      Provider<StudySessionRepository>((ref) {
        final dataSource = ref.watch(studySessionDataSourceProvider);
        return StudySessionRepositoryImpl(dataSource);
      });

  // Controllers
  static final profileControllerProvider =
      StateNotifierProvider<ProfileController, AsyncValue<ProfileState>>((ref) {
        final profileRepo = ref.watch(profileRepositoryProvider);
        final questRepo = ref.watch(questRepositoryProvider);
        final settingRepo = ref.watch(settingRepositoryProvider);
        return ProfileController(profileRepo, questRepo, settingRepo);
      });

  static void dispose() {
    // Dispose all providers if needed
  }
}
