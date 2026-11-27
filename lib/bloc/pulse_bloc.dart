import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:just_audio/just_audio.dart';

import '../logic/queue_manager.dart';
import '../models/track.dart';
import '../services/itunes_api_service.dart';
import '../services/storage_service.dart';

part 'pulse_event.dart';
part 'pulse_state.dart';
part 'pulse_bloc.freezed.dart';

class PulseBloc extends Bloc<PulseEvent, PulseState> {
  PulseBloc({
    required StorageService storage,
    required ItunesApiService api,
    QueueManager? queueManager,
    AudioPlayer? audioPlayer,
  }) : _storage = storage,
       _api = api,
       _queue = queueManager ?? QueueManager(),
       _player = audioPlayer ?? AudioPlayer(),
       super(
         PulseState(
           favourites: storage.loadFavourites(),
           recentSearches: storage.loadRecentSearches(),
           isDarkMode: storage.loadIsDarkMode(),
         ),
       ) {
    on<_PlayFromList>(_onPlayFromList);
    on<_PlayQueueIndex>(_onPlayQueueIndex);
    on<_TogglePlayPause>(_onTogglePlayPause);
    on<_SeekTo>(_onSeekTo);
    on<_Next>(_onNext);
    on<_Previous>(_onPrevious);
    on<_ToggleShuffle>(_onToggleShuffle);
    on<_CycleRepeatMode>(_onCycleRepeatMode);
    on<_ReorderQueue>(_onReorderQueue);
    on<_RemoveFromQueue>(_onRemoveFromQueue);
    on<_ClearUpcoming>(_onClearUpcoming);
    on<_ToggleFavourite>(_onToggleFavourite);
    on<_AddRecentSearch>(_onAddRecentSearch);
    on<_RemoveRecentSearch>(_onRemoveRecentSearch);
    on<_ClearRecentSearches>(_onClearRecentSearches);
    on<_ToggleTheme>(_onToggleTheme);
    on<_PlayerStateChanged>(_onPlayerStateChanged);

    _initAudio();
  }

  final StorageService _storage;
  final ItunesApiService _api;
  final QueueManager _queue;
  final AudioPlayer _player;

  final ValueNotifier<Duration> positionNotifier = ValueNotifier(Duration.zero);
  final ValueNotifier<Duration> durationNotifier = ValueNotifier(
    Track.maxPreviewDuration,
  );

  int _playbackEpoch = 0;
  bool _handlingCompletion = false;
  Future<void> _playbackSerial = Future<void>.value();
  final List<StreamSubscription<dynamic>> _subs = [];

  ItunesApiService get api => _api;

  Duration get duration {
    final raw = durationNotifier.value;
    if (raw.inMilliseconds <= 0) return Track.maxPreviewDuration;
    return raw > Track.maxPreviewDuration ? Track.maxPreviewDuration : raw;
  }

  double progressFor(Duration pos) {
    final total = duration.inMilliseconds;
    if (total <= 0) return 0;
    return (pos.inMilliseconds / total).clamp(0.0, 1.0);
  }

  Future<void> _initAudio() async {
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration.music());
    } catch (_) {
      // Safe to ignore on targets without AudioSession support.
    }

    _subs.add(
      _player.positionStream.listen((pos) {
        final cappedPos = pos > Track.maxPreviewDuration
            ? Track.maxPreviewDuration
            : pos;
        positionNotifier.value = cappedPos;

        // Enforce 30-second preview ceiling so playback never continues past 30s.
        if (pos >= Track.maxPreviewDuration &&
            !_handlingCompletion &&
            !isClosed &&
            state.isPlaying) {
          _handlingCompletion = true;
          unawaited(_player.pause());
          add(
            const PulseEvent.playerStateChanged(
              isPlaying: false,
              isBuffering: false,
              isCompleted: true,
            ),
          );
        }
      }),
    );

    _subs.add(
      _player.durationStream.listen((dur) {
        if (dur != null && dur.inMilliseconds > 0) {
          durationNotifier.value = dur > Track.maxPreviewDuration
              ? Track.maxPreviewDuration
              : dur;
        }
      }),
    );

    _subs.add(
      _player.playerStateStream.listen((playerState) {
        final nextPlaying = playerState.playing;
        final nextBuffering =
            playerState.processingState == ProcessingState.loading ||
            playerState.processingState == ProcessingState.buffering;
        final isCompleted =
            playerState.processingState == ProcessingState.completed;

        if (!isClosed) {
          add(
            PulseEvent.playerStateChanged(
              isPlaying: nextPlaying,
              isBuffering: nextBuffering,
              isCompleted: isCompleted,
            ),
          );
        }
      }),
    );
  }

  PulseState _syncQueueState(
    PulseState base, {
    String? queueSource,
    bool? isPlaying,
    bool? isBuffering,
    String? playbackError,
    bool clearError = false,
  }) {
    return base.copyWith(
      currentTrack: _queue.currentTrack,
      queue: List.unmodifiable(_queue.queue),
      currentIndex: _queue.currentIndex,
      isShuffled: _queue.isShuffled,
      repeatMode: _queue.repeatMode,
      queueSource: queueSource ?? base.queueSource,
      isPlaying: isPlaying ?? base.isPlaying,
      isBuffering: isBuffering ?? base.isBuffering,
      playbackError: clearError ? null : (playbackError ?? base.playbackError),
    );
  }

  Future<void> _loadAndPlay(Track track, Emitter<PulseState> emit) async {
    final url = track.previewUrl;
    if (url == null || url.isEmpty) return;

    final epoch = ++_playbackEpoch;
    _handlingCompletion = false;
    positionNotifier.value = Duration.zero;
    durationNotifier.value = track.duration;
    emit(_syncQueueState(state, isBuffering: true, clearError: true));

    // Serialize native AudioPlayer source changes so rapid taps never
    // leave two audio streams playing simultaneously.
    final completer = Completer<void>();
    _playbackSerial = _playbackSerial.then((_) async {
      try {
        if (epoch != _playbackEpoch || isClosed) return;
        await _player.stop();
        if (epoch != _playbackEpoch || isClosed) return;

        final loadedDuration = await _player.setUrl(url);
        if (epoch != _playbackEpoch || isClosed) return;

        if (loadedDuration != null && loadedDuration.inMilliseconds > 0) {
          durationNotifier.value = loadedDuration > Track.maxPreviewDuration
              ? Track.maxPreviewDuration
              : loadedDuration;
        }
        emit(_syncQueueState(state, isBuffering: false));
        unawaited(_player.play());
      } catch (_) {
        if (epoch != _playbackEpoch || isClosed) return;
        emit(
          _syncQueueState(
            state,
            isBuffering: false,
            isPlaying: false,
            playbackError: 'Unable to play preview.',
          ),
        );
      } finally {
        if (!completer.isCompleted) completer.complete();
      }
    });

    await completer.future;
  }

  Future<void> _onPlayFromList(
    _PlayFromList event,
    Emitter<PulseState> emit,
  ) async {
    final track = _queue.setQueue(event.tracks, event.index);
    if (track == null) return;
    emit(_syncQueueState(state, queueSource: event.sourceName));
    await _loadAndPlay(track, emit);
  }

  Future<void> _onPlayQueueIndex(
    _PlayQueueIndex event,
    Emitter<PulseState> emit,
  ) async {
    final track = _queue.jumpToIndex(event.index);
    if (track == null) return;
    emit(_syncQueueState(state));
    await _loadAndPlay(track, emit);
  }

  Future<void> _onTogglePlayPause(
    _TogglePlayPause event,
    Emitter<PulseState> emit,
  ) async {
    if (state.currentTrack == null) return;
    if (state.isPlaying) {
      await _player.pause();
    } else {
      if (_player.processingState == ProcessingState.completed) {
        await _player.seek(Duration.zero);
      }
      unawaited(_player.play());
    }
  }

  Future<void> _onSeekTo(_SeekTo event, Emitter<PulseState> emit) async {
    final clamped = Duration(
      milliseconds: event.position.inMilliseconds.clamp(
        0,
        duration.inMilliseconds,
      ),
    );
    positionNotifier.value = clamped;
    await _player.seek(clamped);
  }

  Future<void> _onNext(_Next event, Emitter<PulseState> emit) async {
    final result = _queue.next(isAutoAdvance: false);
    await _handleNavigationResult(result, emit);
  }

  Future<void> _onPrevious(_Previous event, Emitter<PulseState> emit) async {
    final result = _queue.previous(positionNotifier.value);
    switch (result.type) {
      case NavigationResultType.restartCurrent:
        positionNotifier.value = Duration.zero;
        await _player.seek(Duration.zero);
        if (!state.isPlaying) {
          unawaited(_player.play());
        }
      case NavigationResultType.playTrack:
        if (result.track != null) {
          emit(_syncQueueState(state));
          await _loadAndPlay(result.track!, emit);
        }
      case NavigationResultType.stop:
        await _player.stop();
        positionNotifier.value = Duration.zero;
        emit(_syncQueueState(state, isPlaying: false));
    }
  }

  Future<void> _handleNavigationResult(
    NavigationResult result,
    Emitter<PulseState> emit,
  ) async {
    switch (result.type) {
      case NavigationResultType.playTrack:
      case NavigationResultType.restartCurrent:
        if (result.track != null) {
          emit(_syncQueueState(state));
          await _loadAndPlay(result.track!, emit);
        }
      case NavigationResultType.stop:
        await _player.pause();
        await _player.seek(Duration.zero);
        positionNotifier.value = Duration.zero;
        emit(_syncQueueState(state, isPlaying: false));
    }
  }

  Future<void> _onPlayerStateChanged(
    _PlayerStateChanged event,
    Emitter<PulseState> emit,
  ) async {
    final changed =
        event.isPlaying != state.isPlaying ||
        event.isBuffering != state.isBuffering;

    if (event.isCompleted && !_handlingCompletion) {
      _handlingCompletion = true;
      final result = _queue.next(isAutoAdvance: true);
      await _handleNavigationResult(result, emit);
      return;
    } else if (!event.isCompleted) {
      _handlingCompletion = false;
    }

    if (changed) {
      emit(
        state.copyWith(
          isPlaying: event.isPlaying,
          isBuffering: event.isBuffering,
        ),
      );
    }
  }

  void _onToggleShuffle(_ToggleShuffle event, Emitter<PulseState> emit) {
    _queue.toggleShuffle();
    emit(_syncQueueState(state));
  }

  void _onCycleRepeatMode(_CycleRepeatMode event, Emitter<PulseState> emit) {
    _queue.cycleRepeatMode();
    emit(_syncQueueState(state));
  }

  void _onReorderQueue(_ReorderQueue event, Emitter<PulseState> emit) {
    _queue.reorder(event.oldIndex, event.newIndex);
    emit(_syncQueueState(state));
  }

  Future<void> _onRemoveFromQueue(
    _RemoveFromQueue event,
    Emitter<PulseState> emit,
  ) async {
    final res = _queue.removeAt(event.index);
    if (res.removedCurrentTrack) {
      if (res.nextTrack != null) {
        emit(_syncQueueState(state));
        await _loadAndPlay(res.nextTrack!, emit);
      } else {
        _playbackEpoch++;
        await _player.stop();
        positionNotifier.value = Duration.zero;
        emit(_syncQueueState(state, isPlaying: false));
      }
    } else {
      emit(_syncQueueState(state));
    }
  }

  void _onClearUpcoming(_ClearUpcoming event, Emitter<PulseState> emit) {
    _queue.clearUpcoming();
    emit(_syncQueueState(state));
  }

  Future<void> _onToggleFavourite(
    _ToggleFavourite event,
    Emitter<PulseState> emit,
  ) async {
    final updated = List<Track>.from(state.favourites);
    final idx = updated.indexWhere((t) => t.id == event.track.id);
    if (idx >= 0) {
      updated.removeAt(idx);
    } else {
      updated.insert(0, event.track);
    }
    emit(state.copyWith(favourites: List.unmodifiable(updated)));
    await _storage.saveFavourites(updated);
  }

  Future<void> _onAddRecentSearch(
    _AddRecentSearch event,
    Emitter<PulseState> emit,
  ) async {
    final trimmed = event.query.trim();
    if (trimmed.isEmpty) return;
    final updated = List<String>.from(state.recentSearches)
      ..removeWhere((q) => q.toLowerCase() == trimmed.toLowerCase())
      ..insert(0, trimmed);
    final capped = updated.length > StorageService.maxRecentSearches
        ? updated.sublist(0, StorageService.maxRecentSearches)
        : updated;
    emit(state.copyWith(recentSearches: List.unmodifiable(capped)));
    await _storage.saveRecentSearches(capped);
  }

  Future<void> _onRemoveRecentSearch(
    _RemoveRecentSearch event,
    Emitter<PulseState> emit,
  ) async {
    final updated = List<String>.from(state.recentSearches)
      ..remove(event.query);
    emit(state.copyWith(recentSearches: List.unmodifiable(updated)));
    await _storage.saveRecentSearches(updated);
  }

  Future<void> _onClearRecentSearches(
    _ClearRecentSearches event,
    Emitter<PulseState> emit,
  ) async {
    emit(state.copyWith(recentSearches: const []));
    await _storage.saveRecentSearches(const []);
  }

  Future<void> _onToggleTheme(
    _ToggleTheme event,
    Emitter<PulseState> emit,
  ) async {
    final next = !state.isDarkMode;
    emit(state.copyWith(isDarkMode: next));
    await _storage.saveIsDarkMode(next);
  }

  @override
  Future<void> close() async {
    for (final sub in _subs) {
      unawaited(sub.cancel());
    }
    positionNotifier.dispose();
    durationNotifier.dispose();
    unawaited(_player.dispose().catchError((_) {}));
    _api.dispose();
    return super.close();
  }
}
