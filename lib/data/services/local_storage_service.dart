import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/profile_data.dart';

class LocalStorageService {
  LocalStorageService(this._preferences);

  final SharedPreferences _preferences;
  static const _profileKeyPrefix = 'profile_';

  String _profileKey(String username) =>
      '$_profileKeyPrefix${username.toLowerCase()}';

  ProfileData? getProfile(String username) {
    final raw = _preferences.getString(_profileKey(username));
    if (raw == null) {
      return null;
    }

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return ProfileData.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProfile(ProfileData profile) async {
    final payload = jsonEncode(profile.toJson());
    await _preferences.setString(_profileKey(profile.loginUsername), payload);
  }
}
