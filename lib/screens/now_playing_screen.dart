import 'package:flutter/material.dart' hide RepeatMode;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/pulse_bloc.dart';
import '../logic/queue_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/motion_widgets.dart';
import '../widgets/pulse_artwork.dart';

/// Full-screen Now Playing view with Hero artwork, swipe-down to dismiss,
/// animated song-tinted background, and complete transport controls.
class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: const Duration(milliseconds: 340),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, _, _) => const NowPlayingScreen(),
        transitionsBuilder: (_, animation, _, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          );
        },
      ),
    );
  }

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  double _dragOffset = 0;

  Color _ambientColorForTrack(int trackId, bool isDark) {
    final palette = isDark
        ? const [
            Color(0xFF2D1B4E),
            Color(0xFF1A2B4C),
            Color(0xFF3B193D),
            Color(0xFF15343D),
            Color(0xFF2B204A),
          ]
        : const [
            Color(0xFFE9E2FA),
            Color(0xFFDCECFB),
            Color(0xFFF6E2EF),
            Color(0xFFDDF3F5),
            Color(0xFFE6E4FA),
          ];
    return palette[trackId.abs() % palette.length];
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<PulseBloc>();
    final state = bloc.state;
    final track = state.currentTrack;
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (track == null) {
      return Scaffold(
        backgroundColor: c.background,
        body: Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ),
      );
    }

    final ambient = _ambientColorForTrack(track.id, isDark);

    return GestureDetector(
      onVerticalDragUpdate: (details) {
        if (details.delta.dy > 0 || _dragOffset > 0) {
          setState(() {
            _dragOffset = (_dragOffset + details.delta.dy).clamp(0.0, 400.0);
          });
        }
      },
      onVerticalDragEnd: (details) {
        if (_dragOffset > 110 || (details.primaryVelocity ?? 0) > 650) {
          Navigator.of(context).pop();
        } else {
          setState(() => _dragOffset = 0);
        }
      },
      child: Transform.translate(
        offset: Offset(0, _dragOffset),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 550),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [ambient, c.background],
                stops: const [0.0, 0.72],
              ),
            ),
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isLandscape =
                      constraints.maxWidth > constraints.maxHeight &&
                      constraints.maxWidth >= 600;

                  return Column(
                    children: [
                      // Drag handle pill
                      Container(
                        margin: const EdgeInsets.only(top: AppSpacing.sm),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: c.textMuted.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      // Header bar
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              constraints: const BoxConstraints(
                                minWidth: 48,
                                minHeight: 48,
                              ),
                              tooltip: 'Dismiss Now Playing',
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 30,
                                color: c.textPrimary,
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    'PLAYING FROM',
                                    style: textTheme.bodySmall?.copyWith(
                                      fontSize: 10,
                                      letterSpacing: 1.2,
                                      color: c.textMuted,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    state.queueSource,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: c.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 48),
                          ],
                        ),
                      ),
                      Expanded(
                        child: isLandscape
                            ? _LandscapeLayout(
                                bloc: bloc,
                                maxHeight: constraints.maxHeight,
                              )
                            : _PortraitLayout(bloc: bloc),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout({required this.bloc});

  final PulseBloc bloc;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            children: [
              _ArtworkCard(bloc: bloc),
              const SizedBox(height: AppSpacing.xl),
              _TrackInfoAndControls(bloc: bloc),
            ],
          ),
        ),
      ),
    );
  }
}

class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout({required this.bloc, required this.maxHeight});

  final PulseBloc bloc;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: (maxHeight * 0.65).clamp(160.0, 320.0),
                ),
                child: _ArtworkCard(bloc: bloc),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xl),
          Expanded(
            child: SingleChildScrollView(
              child: _TrackInfoAndControls(bloc: bloc),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArtworkCard extends StatelessWidget {
  const _ArtworkCard({required this.bloc});

  final PulseBloc bloc;

  @override
  Widget build(BuildContext context) {
    final state = bloc.state;
    final track = state.currentTrack!;
    final c = context.pulseColors;

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v < -300) {
          bloc.add(const PulseEvent.next());
        } else if (v > 300) {
          bloc.add(const PulseEvent.previous());
        }
      },
      child: AspectRatio(
        aspectRatio: 1,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: (state.isPlaying ? c.primary : Colors.black)
                        .withValues(alpha: state.isPlaying ? 0.25 : 0.45),
                    blurRadius: state.isPlaying ? 36 : 24,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: PulseArtwork(
                url: track.highResArtworkUrl,
                size: constraints.maxWidth,
                borderRadius: 24,
                heroTag: 'now-playing-artwork',
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TrackInfoAndControls extends StatelessWidget {
  const _TrackInfoAndControls({required this.bloc});

  final PulseBloc bloc;

  @override
  Widget build(BuildContext context) {
    final state = bloc.state;
    final track = state.currentTrack!;
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.headlineMedium?.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    track.artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: c.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedHeartButton(
              isFavourite: state.isFavourite(track),
              onPressed: () => bloc.add(PulseEvent.toggleFavourite(track)),
              size: 26,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        // Seek bar & timestamps isolated to positionNotifier for 60fps smoothness
        ValueListenableBuilder<Duration>(
          valueListenable: bloc.positionNotifier,
          builder: (_, pos, _) {
            final totalMs = bloc.duration.inMilliseconds.toDouble();
            final currentMs = pos.inMilliseconds.toDouble().clamp(
              0.0,
              totalMs > 0 ? totalMs : 30000.0,
            );
            return Column(
              children: [
                Semantics(
                  label: 'Playback seek bar',
                  value:
                      '${formatDuration(pos)} of ${formatDuration(bloc.duration)}',
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 7,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 18,
                      ),
                      activeTrackColor: c.primary,
                      inactiveTrackColor: c.border,
                      thumbColor: c.textPrimary,
                    ),
                    child: Slider(
                      min: 0,
                      max: totalMs > 0 ? totalMs : 30000,
                      value: currentMs,
                      onChanged: (val) => bloc.add(
                        PulseEvent.seekTo(Duration(milliseconds: val.round())),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatDuration(pos),
                        style: textTheme.bodySmall?.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                      Text(
                        '• 30s PREVIEW',
                        style: textTheme.bodySmall?.copyWith(
                          color: c.accentCyan,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                      Text(
                        formatDuration(bloc.duration),
                        style: textTheme.bodySmall?.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        // Transport controls
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () => bloc.add(const PulseEvent.toggleShuffle()),
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: state.isShuffled ? 'Shuffle on' : 'Shuffle off',
              icon: Icon(
                Icons.shuffle_rounded,
                color: state.isShuffled ? c.accentCyan : c.textSecondary,
              ),
            ),
            IconButton(
              onPressed: () => bloc.add(const PulseEvent.previous()),
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Previous track',
              icon: Icon(
                Icons.skip_previous_rounded,
                size: 34,
                color: c.textPrimary,
              ),
            ),
            AnimatedPlayPauseButton(
              isPlaying: state.isPlaying,
              onPressed: () => bloc.add(const PulseEvent.togglePlayPause()),
              diameter: 66,
              iconSize: 34,
            ),
            IconButton(
              onPressed: () => bloc.add(const PulseEvent.next()),
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Next track',
              icon: Icon(
                Icons.skip_next_rounded,
                size: 34,
                color: c.textPrimary,
              ),
            ),
            IconButton(
              onPressed: () => bloc.add(const PulseEvent.cycleRepeatMode()),
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Repeat mode: ${state.repeatMode.name}',
              icon: Icon(
                state.repeatMode == RepeatMode.one
                    ? Icons.repeat_one_rounded
                    : Icons.repeat_rounded,
                color: state.repeatMode == RepeatMode.off
                    ? c.textSecondary
                    : c.accentCyan,
              ),
            ),
          ],
        ),
        if (state.playbackError != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Center(
            child: Text(
              state.playbackError!,
              style: textTheme.bodySmall?.copyWith(color: c.warning),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: Text(
            'Previews provided courtesy of iTunes',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: c.textMuted),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}
