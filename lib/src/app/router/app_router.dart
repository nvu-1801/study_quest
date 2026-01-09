import 'package:flutter/material.dart';
import 'routes.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/quest/presentation/quest_screen.dart';
import '../../features/stats/presentation/stats_screen.dart';
import '../../features/timer/presentation/timer_screen.dart';

/// Application router
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case Routes.quests:
        return MaterialPageRoute(builder: (_) => const QuestScreen());
      case Routes.timer:
        return MaterialPageRoute(builder: (_) => const TimerScreen());
      case Routes.stats:
        return MaterialPageRoute(builder: (_) => const StatsScreen());

      // TODO: Add other routes
      // case Routes.questDetail:
      //   return MaterialPageRoute(builder: (_) => const QuestDetailPage());
      // case Routes.settings:
      //   return MaterialPageRoute(builder: (_) => const SettingsPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
