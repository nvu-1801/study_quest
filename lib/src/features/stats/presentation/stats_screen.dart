import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/domain/entities/study_session.dart';
import '../../../shared/domain/entities/quest.dart';
import '../../../app/di/providers.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  List<StudySession> _sessions = [];
  List<Quest> _completedQuests = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final sessionRepo = ref.read(Providers.studySessionRepositoryProvider);
      final questRepo = ref.read(Providers.questRepositoryProvider);

      final sessions = await sessionRepo.getSessionsInRange(
        DateTime.now().subtract(const Duration(days: 365)),
        DateTime.now(),
      );
      final quests = await questRepo.getWeeklyQuests(
        DateTime.now().subtract(Duration(days: DateTime.now().weekday - 1)),
      );

      setState(() {
        _sessions = sessions;
        _completedQuests = quests.where((q) => q.isCompleted).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to load stats: $e')));
      }
    }
  }

  int get _totalStudyMinutes =>
      _sessions.fold(0, (sum, session) => sum + session.durationMinutes);
  int get _totalSessions => _sessions.length;
  int get _totalExp =>
      _sessions.fold(0, (sum, session) => sum + session.expGained);
  int get _totalCoins =>
      _sessions.fold(0, (sum, session) => sum + session.coinsGained);
  int get _completedQuestsCount => _completedQuests.length;

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Study Stats')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Stats'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadStats),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Stats
            Text(
              'Overall Statistics',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _StatCard(
                  icon: Icons.timer,
                  title: 'Study Time',
                  value: '${_totalStudyMinutes}m',
                  color: Colors.blue,
                ),
                _StatCard(
                  icon: Icons.play_circle_filled,
                  title: 'Sessions',
                  value: _totalSessions.toString(),
                  color: Colors.green,
                ),
                _StatCard(
                  icon: Icons.stars,
                  title: 'Total EXP',
                  value: _totalExp.toString(),
                  color: Colors.purple,
                ),
                _StatCard(
                  icon: Icons.monetization_on,
                  title: 'Total Coins',
                  value: _totalCoins.toString(),
                  color: Colors.amber,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Quest Stats
            Text(
              'Quest Progress',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Completed Quests',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Total quests finished',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface.withOpacity(0.7),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _completedQuestsCount.toString(),
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Recent Sessions
            if (_sessions.isNotEmpty) ...[
              Text(
                'Recent Sessions',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _sessions.length.clamp(0, 5), // Show last 5 sessions
                itemBuilder: (context, index) {
                  final session =
                      _sessions[_sessions.length -
                          1 -
                          index]; // Most recent first
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(Icons.timer, color: Colors.blue),
                      title: Text('${session.durationMinutes} minutes'),
                      subtitle: Text(
                        '${session.startTime.day}/${session.startTime.month} ${session.startTime.hour}:${session.startTime.minute.toString().padLeft(2, '0')}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '+${session.expGained} EXP',
                            style: const TextStyle(color: Colors.blue),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '+${session.coinsGained} coins',
                            style: const TextStyle(color: Colors.amber),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
