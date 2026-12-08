import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalReadStateSource {
  LocalReadStateSource(this._prefs);

  static const String _storageKey = 'notice_101_read_overrides_v1';
  final SharedPreferences _prefs;

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value as bool));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadState(String id, {required bool isRead}) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  Future<void> saveAllRead(Iterable<String> ids) async {
    final current = loadReadOverrides();
    for (final id in ids) {
      current[id] = true;
    }
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  Future<void> clearAll() async {
    await _prefs.remove(_storageKey);
  }
}
