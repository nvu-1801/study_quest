import '../../domain/entities/study_session.dart';
import '../../domain/repositories/study_session_repository.dart';
import '../datasources/study_session_local_datasource.dart';
import '../models/study_session_hive_model.dart';

/// Implementation of study session repository
class StudySessionRepositoryImpl implements StudySessionRepository {
  final StudySessionLocalDataSource dataSource;

  StudySessionRepositoryImpl(this.dataSource);

  @override
  Future<List<StudySession>> getSessionsByDate(DateTime date) async {
    final models = await dataSource.getSessionsByDate(date);
    return models.map((model) => _modelToEntity(model)).toList();
  }

  @override
  Future<void> saveSession(StudySession session) async {
    final model = _entityToModel(session);
    await dataSource.saveSession(model);
  }

  @override
  Future<void> updateSession(StudySession session) async {
    final model = _entityToModel(session);
    await dataSource.saveSession(model);
  }

  @override
  Future<int> getTotalFocusMinutes(DateTime start, DateTime end) async {
    final allSessions = await dataSource.getAllSessions();
    final focusSessions = allSessions.where(
      (session) =>
          session.mode == SessionMode.focus &&
          session.completed &&
          session.startedAt.isAfter(start.subtract(const Duration(days: 1))) &&
          session.startedAt.isBefore(end.add(const Duration(days: 1))),
    );
    return focusSessions.fold<int>(
      0,
      (sum, session) => sum + session.actualDurationMinutes,
    );
  }

  @override
  Future<List<StudySession>> getSessionsInRange(
    DateTime start,
    DateTime end,
  ) async {
    final allSessions = await dataSource.getAllSessions();
    final filteredModels = allSessions.where((session) {
      return session.startedAt.isAfter(
            start.subtract(const Duration(days: 1)),
          ) &&
          session.startedAt.isBefore(end.add(const Duration(days: 1)));
    }).toList();
    return filteredModels.map((model) => _modelToEntity(model)).toList();
  }

  StudySession _modelToEntity(StudySessionHiveModel model) {
    return StudySession(
      id: model.id,
      mode: model.mode,
      durationMinutes: model.durationMinutes,
      startedAt: model.startedAt,
      endedAt: model.endedAt,
      completed: model.completed,
      expEarned: model.expEarned,
      coinEarned: model.coinEarned,
    );
  }

  StudySessionHiveModel _entityToModel(StudySession entity) {
    return StudySessionHiveModel(
      id: entity.id,
      mode: entity.mode,
      durationMinutes: entity.durationMinutes,
      startedAt: entity.startedAt,
      endedAt: entity.endedAt,
      completed: entity.completed,
      expEarned: entity.expEarned,
      coinEarned: entity.coinEarned,
    );
  }
}
