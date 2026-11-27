import 'dart:math';

import '../models/track.dart';

enum RepeatMode { off, all, one }

enum NavigationResultType { playTrack, restartCurrent, stop }

class NavigationResult {
  const NavigationResult._(this.type, [this.track]);

  const NavigationResult.playTrack(Track track)
    : this._(NavigationResultType.playTrack, track);

  const NavigationResult.restartCurrent(Track track)
    : this._(NavigationResultType.restartCurrent, track);

  const NavigationResult.stop() : this._(NavigationResultType.stop);

  final NavigationResultType type;
  final Track? track;
}

class QueueRemovalResult {
  const QueueRemovalResult({required this.removedCurrentTrack, this.nextTrack});

  final bool removedCurrentTrack;
  final Track? nextTrack;
}

class QueueManager {
  QueueManager({Random? random}) : _random = random ?? Random();

  final Random _random;

  List<Track> _originalQueue = [];
  List<Track> _activeQueue = [];
  int _currentIndex = -1;
  bool _isShuffled = false;
  RepeatMode _repeatMode = RepeatMode.off;

  List<Track> get queue => List.unmodifiable(_activeQueue);
  int get currentIndex => _currentIndex;
  bool get isShuffled => _isShuffled;
  RepeatMode get repeatMode => _repeatMode;

  Track? get currentTrack =>
      (_currentIndex >= 0 && _currentIndex < _activeQueue.length)
      ? _activeQueue[_currentIndex]
      : null;

  List<Track> get upcomingTracks {
    if (_currentIndex < 0 || _currentIndex >= _activeQueue.length - 1) {
      return const [];
    }
    return List.unmodifiable(_activeQueue.sublist(_currentIndex + 1));
  }

  Track? setQueue(List<Track> tracks, int startIndex) {
    if (tracks.isEmpty) {
      _originalQueue = [];
      _activeQueue = [];
      _currentIndex = -1;
      return null;
    }

    final clampedStart = startIndex.clamp(0, tracks.length - 1);
    _originalQueue = List<Track>.from(tracks);

    var targetOriginalIndex = clampedStart;
    if (!_originalQueue[targetOriginalIndex].hasPreview) {
      final nextPlayable = _findPlayableIndex(
        _originalQueue,
        targetOriginalIndex,
        step: 1,
        wrap: false,
      );
      if (nextPlayable == -1) {
        _activeQueue = List<Track>.from(_originalQueue);
        _currentIndex = -1;
        return null;
      }
      targetOriginalIndex = nextPlayable;
    }

    final selected = _originalQueue[targetOriginalIndex];

    if (_isShuffled) {
      _buildShuffledQueueKeeping(selected, originalIndex: targetOriginalIndex);
    } else {
      _activeQueue = List<Track>.from(_originalQueue);
      _currentIndex = targetOriginalIndex;
    }

    return currentTrack;
  }

  void _buildShuffledQueueKeeping(Track current, {int? originalIndex}) {
    final others = <Track>[];
    var skippedOne = false;
    for (var i = 0; i < _originalQueue.length; i++) {
      if (!skippedOne &&
          ((originalIndex != null && i == originalIndex) ||
              (originalIndex == null && _originalQueue[i] == current))) {
        skippedOne = true;
        continue;
      }
      others.add(_originalQueue[i]);
    }
    others.shuffle(_random);
    _activeQueue = [current, ...others];
    _currentIndex = 0;
  }

  NavigationResult next({bool isAutoAdvance = false}) {
    final current = currentTrack;
    if (current == null || _activeQueue.isEmpty) {
      return const NavigationResult.stop();
    }

    if (isAutoAdvance && _repeatMode == RepeatMode.one) {
      return NavigationResult.restartCurrent(current);
    }

    final nextIndex = _findPlayableIndex(
      _activeQueue,
      _currentIndex,
      step: 1,
      wrap: _repeatMode == RepeatMode.all,
    );

    if (nextIndex == -1) {
      return const NavigationResult.stop();
    }

    _currentIndex = nextIndex;
    return NavigationResult.playTrack(_activeQueue[_currentIndex]);
  }

  NavigationResult previous(Duration currentPosition) {
    final current = currentTrack;
    if (current == null || _activeQueue.isEmpty) {
      return const NavigationResult.stop();
    }

    if (currentPosition > const Duration(seconds: 3)) {
      return NavigationResult.restartCurrent(current);
    }

    final prevIndex = _findPlayableIndex(
      _activeQueue,
      _currentIndex,
      step: -1,
      wrap: _repeatMode == RepeatMode.all,
    );

    if (prevIndex == -1) {
      return NavigationResult.restartCurrent(current);
    }

    _currentIndex = prevIndex;
    return NavigationResult.playTrack(_activeQueue[_currentIndex]);
  }

  void toggleShuffle() {
    _isShuffled = !_isShuffled;
    final current = currentTrack;
    if (current == null || _originalQueue.isEmpty) return;

    if (_isShuffled) {
      _buildShuffledQueueKeeping(current);
    } else {
      _activeQueue = List<Track>.from(_originalQueue);
      final idx = _activeQueue.indexOf(current);
      _currentIndex = idx >= 0 ? idx : 0;
    }
  }

  void setRepeatMode(RepeatMode mode) {
    _repeatMode = mode;
  }

  RepeatMode cycleRepeatMode() {
    _repeatMode = switch (_repeatMode) {
      RepeatMode.off => RepeatMode.all,
      RepeatMode.all => RepeatMode.one,
      RepeatMode.one => RepeatMode.off,
    };
    return _repeatMode;
  }

  void reorder(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= _activeQueue.length ||
        newIndex < 0 ||
        newIndex > _activeQueue.length) {
      return;
    }

    var targetIndex = newIndex;
    if (oldIndex < targetIndex) {
      targetIndex -= 1;
    }
    if (oldIndex == targetIndex) return;

    final current = currentTrack;
    final moved = _activeQueue.removeAt(oldIndex);
    _activeQueue.insert(targetIndex, moved);

    if (!_isShuffled) {
      _originalQueue = List<Track>.from(_activeQueue);
    }

    if (current != null) {
      _currentIndex = _activeQueue.indexOf(current);
    }
  }

  QueueRemovalResult removeAt(int index) {
    if (index < 0 || index >= _activeQueue.length) {
      return const QueueRemovalResult(removedCurrentTrack: false);
    }

    final wasCurrent = index == _currentIndex;
    final removed = _activeQueue.removeAt(index);
    _originalQueue.remove(removed);

    if (_activeQueue.isEmpty) {
      _currentIndex = -1;
      return QueueRemovalResult(removedCurrentTrack: wasCurrent);
    }

    if (index < _currentIndex) {
      _currentIndex -= 1;
      return const QueueRemovalResult(removedCurrentTrack: false);
    }

    if (wasCurrent) {
      final nextPlayable = _findPlayableIndex(
        _activeQueue,
        _currentIndex - 1,
        step: 1,
        wrap: _repeatMode == RepeatMode.all,
      );
      if (nextPlayable == -1) {
        _currentIndex = -1;
        return const QueueRemovalResult(removedCurrentTrack: true);
      }
      _currentIndex = nextPlayable;
      return QueueRemovalResult(
        removedCurrentTrack: true,
        nextTrack: _activeQueue[_currentIndex],
      );
    }

    return const QueueRemovalResult(removedCurrentTrack: false);
  }

  void clearUpcoming() {
    if (_currentIndex < 0 || _currentIndex >= _activeQueue.length - 1) return;
    final removedTracks = _activeQueue.sublist(_currentIndex + 1);
    _activeQueue = _activeQueue.sublist(0, _currentIndex + 1);
    for (final t in removedTracks) {
      _originalQueue.remove(t);
    }
  }

  Track? jumpToIndex(int index) {
    if (index < 0 || index >= _activeQueue.length) return null;
    if (!_activeQueue[index].hasPreview) return null;
    _currentIndex = index;
    return _activeQueue[_currentIndex];
  }

  int _findPlayableIndex(
    List<Track> list,
    int fromIndex, {
    required int step,
    required bool wrap,
  }) {
    if (list.isEmpty) return -1;
    final len = list.length;
    for (var offset = 1; offset <= len; offset++) {
      final candidate = fromIndex + offset * step;
      if (candidate < 0 || candidate >= len) {
        if (!wrap) return -1;
        final wrapped = ((candidate % len) + len) % len;
        if (list[wrapped].hasPreview) return wrapped;
      } else if (list[candidate].hasPreview) {
        return candidate;
      }
    }
    return -1;
  }
}
