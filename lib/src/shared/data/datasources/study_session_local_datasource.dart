import 'package:hive/hive.dart';
import '../../../core/constants/hive_boxes.dart';
import '../models/study_session_hive_model.dart';

/// Local data source for study sessions
class StudySessionLocalDataSource {
  final Box<StudySessionHiveModel> _sessionBox;

  StudySessionLocalDataSource()
    : _sessionBox = Hive.box<StudySessionHiveModel>(HiveBoxes.sessions);

  Future<List<StudySessionHiveModel>> getSessionsByDate(DateTime date) async {
    final dateKey = date.toIso8601String().split('T').first;
    return _sessionBox.values.where((session) {
      final sessionDateKey = session.startedAt
          .toIso8601String()
          .split('T')
          .first;
      return sessionDateKey == dateKey;
    }).toList();
  }

  Future<void> saveSession(StudySessionHiveModel session) async {
    await _sessionBox.put(session.id, session);
  }

  Future<List<StudySessionHiveModel>> getAllSessions() async {
    return _sessionBox.values.toList();
  }
}
