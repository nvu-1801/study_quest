import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/domain/entities/quest.dart';
import '../../../app/di/providers.dart';

class QuestScreen extends ConsumerStatefulWidget {
  const QuestScreen({super.key});

  @override
  ConsumerState<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends ConsumerState<QuestScreen> {
  List<Quest> _quests = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuests();
  }

  Future<void> _loadQuests() async {
    try {
      final questRepo = ref.read(Providers.questRepositoryProvider);
      final quests = await questRepo.getDailyQuests(DateTime.now());
      setState(() {
        _quests = quests;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to load quests: $e')));
      }
    }
  }

  Future<void> _completeQuest(Quest quest) async {
    try {
      final questRepo = ref.read(Providers.questRepositoryProvider);
      final profileRepo = ref.read(Providers.profileRepositoryProvider);

      // Mark quest as completed
      final updatedQuest = quest.markCompleted();

      await questRepo.updateQuest(updatedQuest);

      // Award rewards
      await profileRepo.updateExp(quest.expReward);
      await profileRepo.updateCoins(quest.coinReward);

      // Reload quests
      await _loadQuests();

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Quest completed! +${quest.expReward} EXP, +${quest.coinReward} coins',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to complete quest: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quests'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadQuests),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _quests.isEmpty
          ? const Center(child: Text('No quests available today'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _quests.length,
              itemBuilder: (context, index) {
                final quest = _quests[index];
                return _QuestCard(
                  quest: quest,
                  onComplete: () => _completeQuest(quest),
                );
              },
            ),
    );
  }
}

class _QuestCard extends StatelessWidget {
  final Quest quest;
  final VoidCallback onComplete;

  const _QuestCard({required this.quest, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    final progress = quest.currentProgress / quest.targetProgress;
    final isCompleted = quest.isCompleted;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getQuestIcon(quest.type),
                  color: isCompleted ? Colors.green : Colors.blue,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quest.title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              decoration: isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        quest.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isCompleted)
                  const Icon(Icons.check_circle, color: Colors.green, size: 32),
              ],
            ),

            const SizedBox(height: 16),

            // Progress Bar
            if (!isCompleted) ...[
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      backgroundColor: Colors.grey[300],
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${quest.currentProgress}/${quest.targetProgress}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Complete Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: quest.currentProgress >= quest.targetProgress
                      ? onComplete
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Complete Quest'),
                ),
              ),
            ],

            // Rewards
            const SizedBox(height: 12),
            Row(
              children: [
                _RewardChip(
                  icon: Icons.stars,
                  value: quest.expReward,
                  label: 'EXP',
                  color: Colors.blue,
                ),
                const SizedBox(width: 8),
                _RewardChip(
                  icon: Icons.monetization_on,
                  value: quest.coinReward,
                  label: 'Coins',
                  color: Colors.amber,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getQuestIcon(QuestType type) {
    switch (type) {
      case QuestType.studyTime:
        return Icons.timer;
      case QuestType.sessionCount:
        return Icons.play_circle_filled;
      case QuestType.streak:
        return Icons.local_fire_department;
      case QuestType.dailyLogin:
        return Icons.login;
      default:
        return Icons.task_alt;
    }
  }
}

class _RewardChip extends StatelessWidget {
  final IconData icon;
  final int value;
  final String label;
  final Color color;

  const _RewardChip({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            '$value $label',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
