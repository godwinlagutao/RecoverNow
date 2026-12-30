import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UrgeLogStorage {
  static const _key = 'urge_log';

  Future<List<DateTime>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => DateTime.parse(e as String))
        .toList();
  }

  Future<void> add(DateTime timestamp) async {
    final existing = await load();
    existing.add(timestamp);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(existing.map((d) => d.toIso8601String()).toList()),
    );
  }
}