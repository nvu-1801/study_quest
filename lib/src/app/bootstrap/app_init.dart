import 'hive_bootstrap.dart';

/// Initialize the application
class AppInit {
  static Future<void> initialize() async {
    // Initialize Hive
    await HiveBootstrap.init();

    // TODO: Initialize other services
    // - Initialize profile data
    // - Load settings
    // - Check for first launch
  }
}
