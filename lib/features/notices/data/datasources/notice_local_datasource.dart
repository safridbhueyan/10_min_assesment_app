import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(AppConstants.readStateStorageKey);
    if (raw == null || raw.isEmpty) return {};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};
      return decoded.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadOverride(String id, bool isRead) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(
      AppConstants.readStateStorageKey,
      jsonEncode(current),
    );
  }

  Future<void> saveAllReadOverrides(Map<String, bool> overrides) async {
    final current = loadReadOverrides()..addAll(overrides);
    await _prefs.setString(
      AppConstants.readStateStorageKey,
      jsonEncode(current),
    );
  }

  Future<void> clearOverrides() async {
    await _prefs.remove(AppConstants.readStateStorageKey);
  }
}
