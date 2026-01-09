/// Enum for session mode
enum SessionMode { focus, rest }

/// Study session entity
class StudySession {
  final String id;
  final SessionMode mode;
  final int durationMinutes;
  final DateTime startedAt;
  final DateTime? endedAt;
  final bool completed;
  final int expEarned;
  final int coinEarned;

  const StudySession({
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

  /// Get start time (alias for startedAt)
  DateTime get startTime => startedAt;

  /// Get EXP gained (alias for expEarned)
  int get expGained => expEarned;

  /// Get coins gained (alias for coinEarned)
  int get coinsGained => coinEarned;

  /// Mark as completed with rewards
  StudySession complete(DateTime endTime, int exp, int coin) {
    return StudySession(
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
