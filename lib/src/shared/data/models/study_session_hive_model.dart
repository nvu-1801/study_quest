import 'package:hive/hive.dart';
import '../../domain/entities/study_session.dart';

part 'study_session_hive_model.g.dart';

/// Hive model for study session
@HiveType(typeId: 3)
class StudySessionHiveModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final SessionMode mode;

  @HiveField(2)
  final int durationMinutes;

  @HiveField(3)
  final DateTime startedAt;

  @HiveField(4)
  final DateTime? endedAt;

  @HiveField(5)
  final bool completed;

  @HiveField(6)
  final int expEarned;

  @HiveField(7)
  final int coinEarned;

  StudySessionHiveModel({
    required this.id,
    required this.mode,
    required this.durationMinutes,
    required this.startedAt,
    this.endedAt,
    this.completed = false,
    this.expEarned = 0,
    this.coinEarned = 0,
  });

  /// Calculate actual duration if ended
  int get actualDurationMinutes {
    if (endedAt == null) return 0;
    return endedAt!.difference(startedAt).inMinutes;
  }

  /// Mark as completed with rewards
  StudySessionHiveModel complete(DateTime endTime, int exp, int coin) {
    return StudySessionHiveModel(
      id: id,
      mode: mode,
      durationMinutes: durationMinutes,
      startedAt: startedAt,
      endedAt: endTime,
      completed: true,
      expEarned: exp,
      coinEarned: coin,
    );
  }
}
