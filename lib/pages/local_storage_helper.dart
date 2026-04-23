//local_storage.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Helper class to manage local storage using shared_preferences.
/// Stores a list of sugar entries as JSON strings.
class LocalStorageHelper {
  // Key for storing sugar entries in SharedPreferences.
  static const String _sugarEntriesKey = 'sugar_entries';

  /// Saves a list of sugar entries.
  /// Each entry is a Map converted to a JSON string.
  static Future<void> saveSugarEntries(List<Map<String, dynamic>> entries) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> jsonEntries = entries.map((entry) => jsonEncode(entry)).toList();
    await prefs.setStringList(_sugarEntriesKey, jsonEntries);
  }

  /// Retrieves the list of sugar entries.
  /// Returns an empty list if no entries are found.
  static Future<List<Map<String, dynamic>>> getSugarEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonEntries = prefs.getStringList(_sugarEntriesKey);
    if (jsonEntries == null) return [];
    return jsonEntries.map((entry) => jsonDecode(entry) as Map<String, dynamic>).toList();
  }

  /// Clears all stored sugar entries.
  static Future<void> clearSugarEntries() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sugarEntriesKey);
  }
}


