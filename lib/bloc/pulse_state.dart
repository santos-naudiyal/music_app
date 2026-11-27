part of 'pulse_bloc.dart';

@freezed
abstract class PulseState with _$PulseState {
  const PulseState._();

  const factory PulseState({
    @Default([]) List<Track> favourites,
    @Default([]) List<String> recentSearches,
    @Default(true) bool isDarkMode,
    Track? currentTrack,
    @Default([]) List<Track> queue,
    @Default(-1) int currentIndex,
    @Default(false) bool isShuffled,
    @Default(RepeatMode.off) RepeatMode repeatMode,
    @Default('Discover') String queueSource,
    @Default(false) bool isPlaying,
    @Default(false) bool isBuffering,
    String? playbackError,
  }) = _PulseState;

  bool isFavourite(Track track) => favourites.any((t) => t.id == track.id);

  List<Track> get upcomingTracks {
    if (currentIndex < 0 || currentIndex >= queue.length - 1) {
      return const [];
    }
    return queue.sublist(currentIndex + 1);
  }
}
