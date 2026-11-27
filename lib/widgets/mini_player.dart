import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/pulse_bloc.dart';
import '../screens/now_playing_screen.dart';
import '../theme/app_theme.dart';
import 'motion_widgets.dart';
import 'pulse_artwork.dart';

/// Persistent mini player docked above the bottom navigation bar.
class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<PulseBloc>();
    final state = bloc.state;
    final track = state.currentTrack;
    if (track == null) return const SizedBox.shrink();

    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        0,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Material(
        color: c.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        elevation: 6,
        shadowColor: Colors.black.withValues(alpha: 0.4),
        child: InkWell(
          onTap: () => NowPlayingScreen.open(context),
          borderRadius: BorderRadius.circular(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.sm,
                    AppSpacing.sm,
                    AppSpacing.sm,
                    AppSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      PulseArtwork(
                        url: track.artworkUrl,
                        size: 44,
                        borderRadius: 10,
                        heroTag: 'now-playing-artwork',
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              track.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium,
                            ),
                            Text(
                              state.playbackError ?? track.artist,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: state.playbackError != null
                                    ? c.warning
                                    : c.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AnimatedHeartButton(
                        isFavourite: state.isFavourite(track),
                        onPressed: () =>
                            bloc.add(PulseEvent.toggleFavourite(track)),
                        size: 20,
                      ),
                      const SizedBox(width: 2),
                      AnimatedPlayPauseButton(
                        isPlaying: state.isPlaying,
                        onPressed: () =>
                            bloc.add(const PulseEvent.togglePlayPause()),
                        diameter: 42,
                        iconSize: 22,
                      ),
                    ],
                  ),
                ),
                // Thin progress line isolated to positionNotifier.
                ValueListenableBuilder<Duration>(
                  valueListenable: bloc.positionNotifier,
                  builder: (_, pos, _) {
                    return LinearProgressIndicator(
                      value: bloc.progressFor(pos),
                      minHeight: 2.5,
                      backgroundColor: c.border,
                      valueColor: AlwaysStoppedAnimation<Color>(c.accentCyan),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
