import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/repositories/quest_repository.dart';
import '../../domain/repositories/setting_repository.dart';
import '../../domain/usecases/refresh_daily_quests.dart';

/// State for profile controller
class ProfileState {
  final UserProfile? profile;
  final bool isLoading;
  final String? error;

  const ProfileState({this.profile, this.isLoading = false, this.error});

  ProfileState copyWith({
    UserProfile? profile,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// Controller for user profile state using Riverpod
class ProfileController extends StateNotifier<AsyncValue<ProfileState>> {
  final ProfileRepository profileRepository;
  final QuestRepository? questRepository;
  final SettingRepository? settingRepository;

  bool _isUpdating = false;

  ProfileController(
    this.profileRepository, [
    this.questRepository,
    this.settingRepository,
  ]) : super(const AsyncValue.loading()) {
    print('🔧 DEBUG: ProfileController initialized');
    loadProfile(refreshQuests: true); // Only refresh quests on app start
  }

  Future<void> loadProfile({bool refreshQuests = true}) async {
    state = const AsyncValue.loading();
    print('🔧 DEBUG: Loading profile...');
    try {
      final profile = await profileRepository.getProfile();
      state = AsyncValue.data(ProfileState(profile: profile));
      print('🔧 DEBUG: Profile loaded successfully: ${profile?.displayName}');

      // Only refresh daily quests if explicitly requested (e.g., on app start)
      if (refreshQuests &&
          questRepository != null &&
          settingRepository != null) {
        final refreshUseCase = RefreshDailyQuests(
          questRepository!,
          settingRepository!,
        );
        await refreshUseCase.call(DateTime.now());
      }
    } catch (e) {
      print('🔧 DEBUG: Error loading profile: $e');
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> addExp(int exp) async {
    if (_isUpdating) return; // Prevent concurrent updates
    _isUpdating = true;
    try {
      // Update EXP in repository
      await profileRepository.updateExp(exp);

      // Update local state without full reload
      final currentState = state.value;
      if (currentState?.profile != null) {
        final updatedProfile = currentState!.profile!.copyWith(
          exp: currentState.profile!.exp + exp,
        );
        state = AsyncValue.data(currentState.copyWith(profile: updatedProfile));
      } else {
        // Fallback to full reload if no current profile (don't refresh quests)
        await loadProfile(refreshQuests: false);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    } finally {
      _isUpdating = false;
    }
  }

  Future<void> addCoins(int coins) async {
    if (_isUpdating) return; // Prevent concurrent updates
    _isUpdating = true;
    try {
      // Update coins in repository
      await profileRepository.updateCoins(coins);

      // Update local state without full reload
      final currentState = state.value;
      if (currentState?.profile != null) {
        final updatedProfile = currentState!.profile!.copyWith(
          coin: currentState.profile!.coin + coins,
        );
        state = AsyncValue.data(currentState.copyWith(profile: updatedProfile));
      } else {
        // Fallback to full reload if no current profile (don't refresh quests)
        await loadProfile(refreshQuests: false);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    } finally {
      _isUpdating = false;
    }
  }

  Future<void> updateStreak(int newStreak) async {
    if (_isUpdating) return; // Prevent concurrent updates
    _isUpdating = true;
    try {
      // Update streak in repository
      await profileRepository.updateStreak(newStreak);

      // Update local state without full reload
      final currentState = state.value;
      if (currentState?.profile != null) {
        final updatedProfile = currentState!.profile!.copyWith(
          streak: newStreak,
        );
        state = AsyncValue.data(currentState.copyWith(profile: updatedProfile));
      } else {
        // Fallback to full reload if no current profile (don't refresh quests)
        await loadProfile(refreshQuests: false);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    } finally {
      _isUpdating = false;
    }
  }
}
