import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/track.dart';

/// Persists favourites, recent searches, and theme preference locally.
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _favouritesKey = 'pulse_favourites_v1';
  static const _recentSearchesKey = 'pulse_recent_searches_v1';
  static const _darkModeKey = 'pulse_dark_mode_v1';
  static const int maxRecentSearches = 5;

  List<Track> loadFavourites() {
    final raw = _prefs.getStringList(_favouritesKey);
    if (raw == null) return [];
    final tracks = <Track>[];
    for (final item in raw) {
      try {
        final decoded = jsonDecode(item);
        if (decoded is Map<String, dynamic>) {
          tracks.add(Track.fromJson(decoded));
        }
      } catch (_) {
        // Ignore corrupted entries gracefully.
      }
    }
    return tracks;
  }

  Future<void> saveFavourites(List<Track> tracks) async {
    final encoded = tracks.map((t) => jsonEncode(t.toJson())).toList();
    await _prefs.setStringList(_favouritesKey, encoded);
  }

  List<String> loadRecentSearches() {
    return _prefs.getStringList(_recentSearchesKey) ?? [];
  }

  Future<void> saveRecentSearches(List<String> queries) async {
    await _prefs.setStringList(
      _recentSearchesKey,
      queries.take(maxRecentSearches).toList(),
    );
  }

  bool loadIsDarkMode() {
    return _prefs.getBool(_darkModeKey) ?? true;
  }

  Future<void> saveIsDarkMode(bool isDark) async {
    await _prefs.setBool(_darkModeKey, isDark);
  }
}
