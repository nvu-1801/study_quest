import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../shared/domain/entities/user_profile.dart';
import '../../../../shared/domain/entities/study_session.dart';
import '../../../../app/di/providers.dart';
import '../../../../app/router/routes.dart';
import '../widgets/streak_card.dart';
import '../widgets/exp_bar.dart';
import '../widgets/quick_actions.dart';

/// Home page with dashboard
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(Providers.profileControllerProvider);

    return AppScaffold(
      title: 'Study Quest',
      body: profileAsync.when(
        data: (profileState) => FutureBuilder<List<StudySession>>(
          future: ref
              .read(Providers.studySessionRepositoryProvider)
              .getSessionsInRange(
                DateTime.now().subtract(const Duration(days: 30)),
                DateTime.now(),
              ),
          builder: (context, snapshot) {
            final todayMinutes = snapshot.hasData
                ? _calculateTodayFocusMinutes(snapshot.data!)
                : 0;
            return _buildDashboard(
              context,
              profileState.profile!,
              todayMinutes,
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Error loading profile: $error')),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // Always show home for now
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              // Already on home
              break;
            case 1:
              Navigator.of(context).pushNamed(Routes.quests);
              break;
            case 2:
              Navigator.of(context).pushNamed(Routes.timer);
              break;
            case 3:
              Navigator.of(context).pushNamed(Routes.stats);
              break;
            case 4:
              // TODO: Navigate to settings
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_outlined),
            selectedIcon: Icon(Icons.task),
            label: 'Quests',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer),
            label: 'Timer',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(
    BuildContext context,
    UserProfile profile,
    int todayMinutes,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome section
          Text(
            'Welcome back!',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Ready to continue your study quest?',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),

          // Exp bar
          ExpBar(profile: profile),
          const SizedBox(height: 24),

          // Streak and stats
          Row(
            children: [
              Expanded(
                child: StreakCard(
                  streak: profile.streak,
                  icon: Icons.local_fire_department,
                  label: 'Day Streak',
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StreakCard(
                  streak: todayMinutes,
                  icon: Icons.timer,
                  label: 'Minutes',
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StreakCard(
                  streak: profile.coin,
                  icon: Icons.stars,
                  label: 'Coins',
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StreakCard(
                  streak: 0, // TODO: Count completed quests
                  icon: Icons.check_circle,
                  label: 'Quests',
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Quick actions
          Text('Quick Actions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          const QuickActions(),
        ],
      ),
    );
  }

  int _calculateTodayFocusMinutes(List<StudySession> sessions) {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final todayEnd = todayStart.add(const Duration(days: 1));

    return sessions
        .where(
          (session) =>
              session.startedAt.isAfter(todayStart) &&
              session.startedAt.isBefore(todayEnd) &&
              session.completed,
        )
        .fold(0, (sum, session) => sum + session.actualDurationMinutes);
  }
}
