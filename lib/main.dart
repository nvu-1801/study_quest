import 'package:flutter/material.dart';
import 'src/app/app.dart';
import 'src/app/bootstrap/app_init.dart';
import 'src/core/theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the application
  await AppInit.initialize();

  // Create theme controller
  final themeController = ThemeController();

  runApp(StudyQuestApp(themeController: themeController));
}

// Old demo code removed - using new architecture
