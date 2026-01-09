import 'package:hive/hive.dart';
import '../../../core/constants/hive_boxes.dart';
import '../../../core/errors/app_exception.dart';
import '../models/user_profile_hive_model.dart';

/// Local data source for user profile
class ProfileLocalDataSource {
  final Box<UserProfileHiveModel> _box;

  ProfileLocalDataSource()
    : _box = Hive.box<UserProfileHiveModel>(HiveBoxes.userProfile);

  static const String _profileKey = 'user_profile';

  Future<UserProfileHiveModel?> getProfile() async {
    try {
      return _box.get(_profileKey);
    } catch (e) {
      throw CacheException('Failed to get profile', originalError: e);
    }
  }

  Future<void> saveProfile(UserProfileHiveModel profile) async {
    try {
      await _box.put(_profileKey, profile);
    } catch (e) {
      throw CacheException('Failed to save profile', originalError: e);
    }
  }

  Future<void> deleteProfile() async {
    try {
      await _box.delete(_profileKey);
    } catch (e) {
      throw CacheException('Failed to delete profile', originalError: e);
    }
  }
}
