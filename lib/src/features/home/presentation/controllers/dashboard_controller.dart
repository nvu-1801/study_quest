import 'package:flutter/material.dart';
import '../../domain/entities/dashboard_state.dart';

/// Controller for dashboard/home page
class DashboardController extends ChangeNotifier {
  DashboardState? _state;
  bool _isLoading = false;
  String? _error;

  DashboardState? get state => _state;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadDashboard() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Load dashboard data
      _state = const DashboardState(
        level: 1,
        currentExp: 0,
        expToNextLevel: 100,
        coins: 0,
        streak: 0,
        todayMinutes: 0,
        todayQuests: 0,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
