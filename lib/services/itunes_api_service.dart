import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../models/track.dart';

const _itunesSearchUrl = 'https://itunes.apple.com/search';

class RateLimitException implements Exception {
  const RateLimitException([
    this.message =
        'The iTunes API temporarily pauses requests after ~20 calls per minute.',
  ]);

  final String message;

  @override
  String toString() => message;
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class _CachedResult {
  _CachedResult(this.tracks, this.fetchedAt);
  final List<Track> tracks;
  final DateTime fetchedAt;
}

List<Track> _parseItunesTracksPayload(Uint8List bodyBytes) {
  final bodyText = utf8.decode(bodyBytes);
  final decoded = jsonDecode(bodyText);
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('Unexpected response format from iTunes.');
  }

  final results = decoded['results'];
  if (results is! List) return const [];

  return results
      .whereType<Map<String, dynamic>>()
      .map(Track.fromJson)
      .where((t) => t.id != 0)
      .toList(growable: false);
}

class ItunesApiService {
  ItunesApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  final Map<String, _CachedResult> _cache = {};
  final Map<String, Future<List<Track>>> _inFlight = {};

  static const _timeout = Duration(seconds: 12);
  static const _cacheTtl = Duration(minutes: 5);

  /// Searches iTunes for songs matching [query].
  Future<List<Track>> searchTracks(
    String query, {
    int limit = 25,
    bool forceRefresh = false,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];

    final cacheKey = '${trimmed.toLowerCase()}::$limit';
    if (!forceRefresh) {
      final cached = _cache[cacheKey];
      if (cached != null &&
          DateTime.now().difference(cached.fetchedAt) < _cacheTtl) {
        return cached.tracks;
      }
      final existing = _inFlight[cacheKey];
      if (existing != null) return existing;
    }

    final uri = Uri.parse(_itunesSearchUrl).replace(
      queryParameters: {
        'term': trimmed,
        'media': 'music',
        'entity': 'song',
        'limit': '$limit',
      },
    );

    final future = _fetchItunesTracks(uri)
        .then((tracks) {
          _cache[cacheKey] = _CachedResult(tracks, DateTime.now());
          return tracks;
        })
        .whenComplete(() {
          _inFlight.remove(cacheKey);
        });

    _inFlight[cacheKey] = future;
    return future;
  }

  /// Fetches tracks for the Discover feed based on the selected mood/genre chip.
  Future<List<Track>> fetchDiscoverTracks({
    String category = 'All',
    bool forceRefresh = false,
  }) async {
    final term = switch (category) {
      'Electronic' => 'daft punk',
      'Chill' => 'tycho',
      'Pop' => 'the weeknd',
      'Rock' => 'radiohead',
      'Hip-Hop' => 'kendrick lamar',
      _ => 'synthwave',
    };
    return searchTracks(term, limit: 25, forceRefresh: forceRefresh);
  }

  Future<List<Track>> _fetchItunesTracks(Uri uri) async {
    try {
      final response = await _client.get(uri).timeout(_timeout);

      if (response.statusCode == 403 || response.statusCode == 429) {
        throw const RateLimitException();
      }
      if (response.statusCode != 200) {
        throw ApiException(
          'iTunes returned status ${response.statusCode}. Please try again.',
        );
      }

      // iTunes returns JSON with `text/javascript` content-type; decode manually.
      return await compute(_parseItunesTracksPayload, response.bodyBytes);
    } on RateLimitException {
      rethrow;
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException('Request timed out. Check your connection.');
    } on SocketException {
      throw const ApiException(
        'You appear to be offline. Check your internet connection.',
      );
    } on FormatException {
      throw const ApiException('Could not parse response from iTunes.');
    } catch (e) {
      throw ApiException('Failed to reach iTunes: $e');
    }
  }

  void dispose() {
    _client.close();
  }
}
