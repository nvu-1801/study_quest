import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/routes.dart';
import '../../../../app/di/providers.dart';

/// Quick action buttons
class QuickActions extends ConsumerWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(Providers.profileControllerProvider);

    return profileAsync.when(
      data: (profileState) => Column(
        children: [
          _QuickActionButton(
            icon: Icons.play_circle_filled,
            title: 'Start Timer',
            subtitle: 'Begin a study session',
            color: Colors.blue,
            onTap: () {
              Navigator.of(context).pushNamed(Routes.timer);
            },
          ),
          const SizedBox(height: 12),
          _QuickActionButton(
            icon: Icons.task_alt,
            title: 'View Quests',
            subtitle: 'Complete daily quests',
            color: Colors.green,
            onTap: () {
              Navigator.of(context).pushNamed(Routes.quests);
            },
          ),
          const SizedBox(height: 12),
          _QuickActionButton(
            icon: Icons.bar_chart,
            title: 'View Stats',
            subtitle:
                '${profileState.profile?.streak ?? 0} day streak • ${profileState.profile?.coin ?? 0} coins',
            color: Colors.purple,
            onTap: () {
              Navigator.of(context).pushNamed(Routes.stats);
            },
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) =>
          Center(child: Text('Error loading profile: $error')),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
