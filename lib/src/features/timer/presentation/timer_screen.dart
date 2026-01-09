import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/domain/entities/study_session.dart';
import '../../../app/di/providers.dart';

class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({super.key});

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  bool _isRunning = false;
  bool _isPaused = false;
  int _selectedMinutes = 25; // Default Pomodoro: 25 minutes
  int _remainingSeconds = 25 * 60;
  DateTime? _sessionStartTime;

  final List<int> _presetTimes = [5, 15, 25, 45, 60]; // minutes

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(minutes: _selectedMinutes),
    );
    _animation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(_animationController);
    _animationController.addListener(_onAnimationUpdate);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectTime(int minutes) {
    setState(() {
      _selectedMinutes = minutes;
      _remainingSeconds = minutes * 60;
      _isRunning = false;
      _isPaused = false;
      _sessionStartTime = null;
    });
    _animationController.reset();
    _animationController.duration = Duration(minutes: minutes);
  }

  void _startTimer() {
    setState(() {
      _isRunning = true;
      _isPaused = false;
      _sessionStartTime = DateTime.now();
    });
    _animationController.forward();
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
      _isPaused = true;
    });
    _animationController.stop();
  }

  void _stopTimer() async {
    _animationController.reset();

    // Save study session if it was started
    if (_sessionStartTime != null) {
      final endTime = DateTime.now();
      final duration = endTime.difference(_sessionStartTime!);

      if (duration.inMinutes >= 1) {
        // Only save sessions >= 1 minute
        final session = StudySession(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          mode: SessionMode.focus,
          durationMinutes: duration.inMinutes,
          startedAt: _sessionStartTime!,
          endedAt: endTime,
          completed: true,
          expEarned: duration.inMinutes * 2, // 2 EXP per minute
          coinEarned: duration.inMinutes ~/ 5, // 1 coin per 5 minutes
        );

        try {
          final studySessionRepo = ref.read(
            Providers.studySessionRepositoryProvider,
          );
          await studySessionRepo.saveSession(session);

          // Update profile with EXP and coins
          final profileRepo = ref.read(Providers.profileRepositoryProvider);
          await profileRepo.updateExp(session.expGained);
          await profileRepo.updateCoins(session.coinsGained);

          // Show success message
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Session completed! +${session.expGained} EXP, +${session.coinsGained} coins',
                ),
                backgroundColor: Colors.green,
              ),
            );
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to save session: $e'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      }
    }

    setState(() {
      _isRunning = false;
      _isPaused = false;
      _remainingSeconds = _selectedMinutes * 60;
      _sessionStartTime = null;
    });
  }

  void _onAnimationUpdate() {
    if (_animationController.isCompleted) {
      _stopTimer();
      // Show completion dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Session Complete!'),
          content: const Text('Great job! Your study session is finished.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _animationController.value;
    final remainingMinutes = (_remainingSeconds ~/ 60);
    final remainingSeconds = (_remainingSeconds % 60);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Timer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // TODO: Navigate to session history
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Time Presets
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _presetTimes.length,
                itemBuilder: (context, index) {
                  final minutes = _presetTimes[index];
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text('${minutes}m'),
                      selected: _selectedMinutes == minutes,
                      onSelected: _isRunning
                          ? null
                          : (_) => _selectTime(minutes),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Circular Progress Timer
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 250,
                  height: 250,
                  child: Stack(
                    children: [
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _isRunning ? Colors.blue : Colors.orange,
                            ),
                          );
                        },
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${remainingMinutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}',
                              style: Theme.of(context).textTheme.headlineLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontFeatures: [
                                      const FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _isRunning
                                  ? 'Focusing...'
                                  : _isPaused
                                  ? 'Paused'
                                  : 'Ready',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface.withOpacity(0.7),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_isRunning && !_isPaused) ...[
                  // Start Button
                  ElevatedButton.icon(
                    onPressed: _startTimer,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ] else if (_isRunning) ...[
                  // Pause Button
                  ElevatedButton.icon(
                    onPressed: _pauseTimer,
                    icon: const Icon(Icons.pause),
                    label: const Text('Pause'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ] else ...[
                  // Resume Button
                  ElevatedButton.icon(
                    onPressed: _startTimer,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Resume'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ],

                const SizedBox(width: 16),

                // Stop Button (only show when running or paused)
                if (_isRunning || _isPaused)
                  OutlinedButton.icon(
                    onPressed: _stopTimer,
                    icon: const Icon(Icons.stop),
                    label: const Text('Stop'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 32),

            // Session Info
            if (_sessionStartTime != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Current Session',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Started: ${_sessionStartTime!.hour.toString().padLeft(2, '0')}:${_sessionStartTime!.minute.toString().padLeft(2, '0')}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        'Potential rewards: ${(_remainingSeconds ~/ 60) * 2} EXP, ${(_remainingSeconds ~/ 60) ~/ 5} coins',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
