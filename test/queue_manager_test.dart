import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:pulse_music_player/logic/queue_manager.dart';
import 'package:pulse_music_player/models/track.dart';

Track _track(int id, {bool hasPreview = true}) {
  return Track(
    id: id,
    title: 'Track $id',
    artist: 'Artist $id',
    album: 'Album $id',
    artworkUrl: 'https://example.com/$id.jpg',
    previewUrl: hasPreview ? 'https://example.com/$id.m4a' : null,
  );
}

void main() {
  group('QueueManager', () {
    test('Rule 1: setQueue starts at tapped song and sets full queue', () {
      final manager = QueueManager();
      final tracks = [_track(1), _track(2), _track(3)];

      final current = manager.setQueue(tracks, 1);

      expect(current?.id, 2);
      expect(manager.currentIndex, 1);
      expect(manager.queue.map((t) => t.id), [1, 2, 3]);
    });

    test('Rule 2: previous restarts current song if > 3 seconds played', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2), _track(3)], 1);

      final result = manager.previous(const Duration(seconds: 4));

      expect(result.type, NavigationResultType.restartCurrent);
      expect(result.track?.id, 2);
      expect(manager.currentIndex, 1);
    });

    test('Rule 2: previous goes to previous song if <= 3 seconds played', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2), _track(3)], 1);

      final result = manager.previous(const Duration(seconds: 3));

      expect(result.type, NavigationResultType.playTrack);
      expect(result.track?.id, 1);
      expect(manager.currentIndex, 0);
    });

    test('Rule 3: Repeat Off stops at the end of the last song', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2)], 1);
      manager.setRepeatMode(RepeatMode.off);

      final result = manager.next(isAutoAdvance: true);

      expect(result.type, NavigationResultType.stop);
      expect(result.track, isNull);
    });

    test('Rule 3: Repeat All wraps to the first song at the end', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2)], 1);
      manager.setRepeatMode(RepeatMode.all);

      final result = manager.next(isAutoAdvance: true);

      expect(result.type, NavigationResultType.playTrack);
      expect(result.track?.id, 1);
      expect(manager.currentIndex, 0);
    });

    test(
      'Rule 3: Repeat One replays current song on auto-advance, but manual Next moves to next',
      () {
        final manager = QueueManager();
        manager.setQueue([_track(1), _track(2), _track(3)], 0);
        manager.setRepeatMode(RepeatMode.one);

        final autoResult = manager.next(isAutoAdvance: true);
        expect(autoResult.type, NavigationResultType.restartCurrent);
        expect(autoResult.track?.id, 1);
        expect(manager.currentIndex, 0);

        final manualResult = manager.next(isAutoAdvance: false);
        expect(manualResult.type, NavigationResultType.playTrack);
        expect(manualResult.track?.id, 2);
        expect(manager.currentIndex, 1);
      },
    );

    test(
      'Rule 4: Shuffle on keeps current song and plays all remaining without repeats; Shuffle off restores original order from current song',
      () {
        final manager = QueueManager(random: Random(42));
        final tracks = [_track(1), _track(2), _track(3), _track(4), _track(5)];
        manager.setQueue(tracks, 2); // Currently playing Track 3.

        manager.toggleShuffle();
        expect(manager.isShuffled, isTrue);
        expect(manager.currentTrack?.id, 3);
        expect(manager.currentIndex, 0);

        final playedIds = <int>[manager.currentTrack!.id];
        for (var i = 0; i < 4; i++) {
          final res = manager.next();
          expect(res.type, NavigationResultType.playTrack);
          playedIds.add(res.track!.id);
        }
        // All 5 songs played with no duplicates.
        expect(playedIds.toSet().length, 5);
        expect(playedIds.first, 3);

        // Next at end stops when Repeat Off.
        expect(manager.next().type, NavigationResultType.stop);

        // Turn shuffle off while on some track; original order is restored
        // continuing from the current song.
        final currentIdBeforeUnshuffle = manager.currentTrack!.id;
        manager.toggleShuffle();
        expect(manager.isShuffled, isFalse);
        expect(manager.queue.map((t) => t.id), [1, 2, 3, 4, 5]);
        expect(manager.currentTrack?.id, currentIdBeforeUnshuffle);
        expect(manager.currentIndex, currentIdBeforeUnshuffle - 1);
      },
    );

    test(
      'Rule 5: Removing currently playing song moves to next playable song or stops if none',
      () {
        final manager = QueueManager();
        manager.setQueue([_track(1), _track(2), _track(3)], 1);

        final res1 = manager.removeAt(1);
        expect(res1.removedCurrentTrack, isTrue);
        expect(res1.nextTrack?.id, 3);
        expect(manager.currentTrack?.id, 3);

        // Remove the last remaining song at currentIndex.
        final res2 = manager.removeAt(1);
        expect(res2.removedCurrentTrack, isTrue);
        expect(res2.nextTrack, isNull);
        expect(manager.currentTrack, isNull);
      },
    );

    test('Rule 6: Next and auto-advance skip tracks without previewUrl', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2, hasPreview: false), _track(3)], 0);

      final res = manager.next(isAutoAdvance: true);
      expect(res.type, NavigationResultType.playTrack);
      expect(res.track?.id, 3);
    });

    test('Reorder and clearUpcoming maintain currentTrack consistency', () {
      final manager = QueueManager();
      manager.setQueue([_track(1), _track(2), _track(3), _track(4)], 1);

      // Move Track 4 (index 3) before Track 2 (index 1).
      manager.reorder(3, 1);
      expect(manager.queue.map((t) => t.id), [1, 4, 2, 3]);
      expect(manager.currentTrack?.id, 2);
      expect(manager.currentIndex, 2);

      manager.clearUpcoming();
      expect(manager.queue.map((t) => t.id), [1, 4, 2]);
      expect(manager.upcomingTracks, isEmpty);
    });
  });
}
