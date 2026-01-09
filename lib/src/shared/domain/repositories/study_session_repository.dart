import '../entities/study_session.dart';

/// Study session repository interface
abstract class StudySessionRepository {
  Future<List<StudySession>> getSessionsByDate(DateTime date);
  Future<void> saveSession(StudySession session);
  Future<void> updateSession(StudySession session);
  Future<int> getTotalFocusMinutes(DateTime start, DateTime end);
  Future<List<StudySession>> getSessionsInRange(DateTime start, DateTime end);
}
