import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pulse_music_player/models/track.dart';
import 'package:pulse_music_player/services/itunes_api_service.dart';

void main() {
  group('ItunesApiService', () {
    test(
      'decodes text/javascript UTF-8 response and passes required iTunes query params',
      () async {
        Uri? capturedUri;
        final mockClient = MockClient((request) async {
          capturedUri = request.url;
          final payload = jsonEncode({
            'resultCount': 2,
            'results': [
              {
                'trackId': 101,
                'trackName': 'Instant Crush',
                'artistName': 'Daft Punk',
                'collectionName': 'Random Access Memories',
                'artworkUrl100': 'https://example.com/100x100bb.jpg',
                'previewUrl': 'https://example.com/preview.m4a',
                'trackTimeMillis': 337000,
              },
              {
                'trackId': 102,
                'trackName': 'No Preview Song',
                'artistName': 'Artist',
                'collectionName': 'Album',
                'artworkUrl100': '',
                'previewUrl': null,
              },
            ],
          });
          return http.Response.bytes(
            utf8.encode(payload),
            200,
            headers: {'content-type': 'text/javascript; charset=utf-8'},
          );
        });

        final service = ItunesApiService(client: mockClient);
        final tracks = await service.searchTracks('Daft Punk', limit: 25);

        expect(capturedUri?.host, 'itunes.apple.com');
        expect(capturedUri?.path, '/search');
        expect(capturedUri?.queryParameters['term'], 'Daft Punk');
        expect(capturedUri?.queryParameters['media'], 'music');
        expect(capturedUri?.queryParameters['entity'], 'song');
        expect(capturedUri?.queryParameters['limit'], '25');

        expect(tracks.length, 2);
        expect(tracks[0].hasPreview, isTrue);
        expect(
          tracks[0].highResArtworkUrl,
          'https://example.com/600x600bb.jpg',
        );
        // Preview duration is capped at 30 seconds even if trackTimeMillis > 30s.
        expect(tracks[0].duration, const Duration(seconds: 30));

        expect(tracks[1].hasPreview, isFalse);
        expect(tracks[1].artworkUrl, isEmpty);

        service.dispose();
      },
    );

    test(
      'returns empty list for whitespace-only query without HTTP call',
      () async {
        var called = false;
        final mockClient = MockClient((_) async {
          called = true;
          return http.Response('{}', 200);
        });

        final service = ItunesApiService(client: mockClient);
        final tracks = await service.searchTracks('   ');

        expect(tracks, isEmpty);
        expect(called, isFalse);
        service.dispose();
      },
    );

    test('throws RateLimitException on HTTP 403', () async {
      final mockClient = MockClient(
        (_) async => http.Response('Forbidden', 403),
      );
      final service = ItunesApiService(client: mockClient);

      expect(
        () => service.searchTracks('daft punk'),
        throwsA(isA<RateLimitException>()),
      );
      service.dispose();
    });

    test('throws ApiException on invalid JSON', () async {
      final mockClient = MockClient(
        (_) async => http.Response('not-json', 200),
      );
      final service = ItunesApiService(client: mockClient);

      expect(
        () => service.searchTracks('daft punk'),
        throwsA(isA<ApiException>()),
      );
      service.dispose();
    });

    test('handles empty results array gracefully', () async {
      final mockClient = MockClient(
        (_) async => http.Response('{"resultCount": 0, "results": []}', 200),
      );
      final service = ItunesApiService(client: mockClient);
      final tracks = await service.searchTracks('zzzzunknown');

      expect(tracks, isEmpty);
      service.dispose();
    });
  });

  group('Track preview duration cap', () {
    test('caps Track.duration at 30 seconds', () {
      final track = Track.fromJson({
        'trackId': 1,
        'trackName': 'Long Track',
        'artistName': 'Artist',
        'trackTimeMillis': 240000,
      });
      expect(track.duration, const Duration(seconds: 30));
    });
  });
}
