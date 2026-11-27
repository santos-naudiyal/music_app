part of 'pulse_bloc.dart';

@freezed
sealed class PulseEvent with _$PulseEvent {
  const factory PulseEvent.playFromList({
    required List<Track> tracks,
    required int index,
    required String sourceName,
  }) = _PlayFromList;

  const factory PulseEvent.playQueueIndex(int index) = _PlayQueueIndex;
  const factory PulseEvent.togglePlayPause() = _TogglePlayPause;
  const factory PulseEvent.seekTo(Duration position) = _SeekTo;
  const factory PulseEvent.next() = _Next;
  const factory PulseEvent.previous() = _Previous;
  const factory PulseEvent.toggleShuffle() = _ToggleShuffle;
  const factory PulseEvent.cycleRepeatMode() = _CycleRepeatMode;
  const factory PulseEvent.reorderQueue({
    required int oldIndex,
    required int newIndex,
  }) = _ReorderQueue;
  const factory PulseEvent.removeFromQueue(int index) = _RemoveFromQueue;
  const factory PulseEvent.clearUpcoming() = _ClearUpcoming;

  const factory PulseEvent.toggleFavourite(Track track) = _ToggleFavourite;
  const factory PulseEvent.addRecentSearch(String query) = _AddRecentSearch;
  const factory PulseEvent.removeRecentSearch(String query) =
      _RemoveRecentSearch;
  const factory PulseEvent.clearRecentSearches() = _ClearRecentSearches;
  const factory PulseEvent.toggleTheme() = _ToggleTheme;

  // Internal audio stream sync events
  const factory PulseEvent.playerStateChanged({
    required bool isPlaying,
    required bool isBuffering,
    required bool isCompleted,
  }) = _PlayerStateChanged;
}
