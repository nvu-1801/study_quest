import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import 'router/app_router.dart';
import 'router/routes.dart';

/// Main application widget
class StudyQuestApp extends StatelessWidget {
  final ThemeController themeController;

  const StudyQuestApp({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: AnimatedBuilder(
        animation: themeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'Study Quest',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeController.themeMode,
            initialRoute: Routes.home,
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}
