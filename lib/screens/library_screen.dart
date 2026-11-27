import 'package:flutter/material.dart' hide RepeatMode;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/pulse_bloc.dart';
import '../logic/queue_manager.dart';
import '../models/track.dart';
import '../theme/app_theme.dart';
import '../widgets/motion_widgets.dart';
import '../widgets/pulse_artwork.dart';
import '../widgets/track_row.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedTab = 0; // 0 = Favourites, 1 = Queue

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<PulseBloc>();
    final state = bloc.state;
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          PulseTopBar(
            sectionTitle: 'Library',
            isDarkMode: state.isDarkMode,
            onToggleTheme: () => bloc.add(const PulseEvent.toggleTheme()),
          ),
          // Segmented pill switcher: Favourites | Queue
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: c.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _TabPill(
                      icon: Icons.favorite_border_rounded,
                      label: 'Favourites',
                      count: state.favourites.length,
                      selected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                  ),
                  Expanded(
                    child: _TabPill(
                      icon: Icons.queue_music_rounded,
                      label: 'Queue',
                      count: state.queue.length,
                      selected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: _selectedTab == 0
                ? _FavouritesTab(bloc: bloc, c: c, textTheme: textTheme)
                : _QueueTab(bloc: bloc, c: c, textTheme: textTheme),
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.icon,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: selected ? c.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? c.onPrimary : c.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    color: selected ? c.onPrimary : c.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: selected
                      ? c.onPrimary.withValues(alpha: 0.16)
                      : c.surfaceElevated,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: selected ? c.onPrimary : c.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FavouritesTab extends StatelessWidget {
  const _FavouritesTab({
    required this.bloc,
    required this.c,
    required this.textTheme,
  });

  final PulseBloc bloc;
  final PulseColors c;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final state = bloc.state;
    final favs = state.favourites;

    if (favs.isEmpty) {
      return const _EmptyState(
        icon: Icons.favorite_border_rounded,
        title: 'No favourites yet',
        message: 'Tap the heart on any song to save it here across restarts.',
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        140,
      ),
      children: [
        // Liked Songs summary card
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: c.accentPink.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.auto_awesome_rounded, color: c.accentPink),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Liked Songs', style: textTheme.titleMedium),
                    Text(
                      '${favs.length} ${favs.length == 1 ? 'track' : 'tracks'}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => bloc.add(
                  PulseEvent.playFromList(
                    tracks: favs,
                    index: 0,
                    sourceName: 'Favourites',
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: c.primary,
                  foregroundColor: c.onPrimary,
                ),
                icon: const Icon(Icons.play_arrow_rounded, size: 20),
                label: const Text('Play All'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...List.generate(favs.length, (index) {
          final track = favs[index];
          final isCurrent = state.currentTrack?.id == track.id;
          return TrackRow(
            track: track,
            isCurrent: isCurrent,
            isPlaying: isCurrent && state.isPlaying,
            isFavourite: true,
            showPreviewTag: false,
            onTap: () => bloc.add(
              PulseEvent.playFromList(
                tracks: favs,
                index: index,
                sourceName: 'Favourites',
              ),
            ),
            onToggleFavourite: () =>
                bloc.add(PulseEvent.toggleFavourite(track)),
          );
        }),
      ],
    );
  }
}

class _QueueTab extends StatelessWidget {
  const _QueueTab({
    required this.bloc,
    required this.c,
    required this.textTheme,
  });

  final PulseBloc bloc;
  final PulseColors c;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final state = bloc.state;
    final queue = state.queue;
    final current = state.currentTrack;
    final currentIdx = state.currentIndex;

    if (queue.isEmpty || current == null) {
      return const _EmptyState(
        icon: Icons.queue_music_rounded,
        title: 'Your queue is empty',
        message:
            'Play a song from Discover, Search, or Favourites to build your queue.',
      );
    }

    final upcoming = state.upcomingTracks;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Queue controls header
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Next in Queue', style: textTheme.titleMedium),
                            Text(
                              '${upcoming.length} upcoming',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            bloc.add(const PulseEvent.toggleShuffle()),
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                        ),
                        tooltip: 'Shuffle',
                        icon: Icon(
                          Icons.shuffle_rounded,
                          color: state.isShuffled
                              ? c.accentCyan
                              : c.textSecondary,
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            bloc.add(const PulseEvent.cycleRepeatMode()),
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                        ),
                        tooltip: 'Repeat',
                        icon: Icon(
                          state.repeatMode == RepeatMode.one
                              ? Icons.repeat_one_rounded
                              : Icons.repeat_rounded,
                          color: state.repeatMode == RepeatMode.off
                              ? c.textSecondary
                              : c.accentCyan,
                        ),
                      ),
                      OutlinedButton(
                        onPressed: upcoming.isEmpty
                            ? null
                            : () => bloc.add(const PulseEvent.clearUpcoming()),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: c.border),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: const Text('Clear upcoming'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'NOW PLAYING',
                  style: textTheme.bodySmall?.copyWith(
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    color: c.textMuted,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Dismissible(
                  key: ValueKey('now-playing-${current.id}-$currentIdx'),
                  direction: DismissDirection.endToStart,
                  background: _RemoveBackground(c: c),
                  onDismissed: (_) =>
                      bloc.add(PulseEvent.removeFromQueue(currentIdx)),
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: c.surfaceHighlight,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: c.primary.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            PulseArtwork(
                              url: current.artworkUrl,
                              size: 52,
                              borderRadius: 12,
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    current.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.titleMedium?.copyWith(
                                      color: c.primary,
                                    ),
                                  ),
                                  Text(
                                    current.artist,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: c.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            PulseEqualizerBars(
                              isPlaying: state.isPlaying,
                              size: 20,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: ValueListenableBuilder<Duration>(
                            valueListenable: bloc.positionNotifier,
                            builder: (_, pos, _) => LinearProgressIndicator(
                              value: bloc.progressFor(pos),
                              minHeight: 4,
                              backgroundColor: c.border,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                c.accentCyan,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'UP NEXT • DRAG TO REORDER • SWIPE TO REMOVE',
                  style: textTheme.bodySmall?.copyWith(
                    letterSpacing: 0.8,
                    fontWeight: FontWeight.w700,
                    color: c.textMuted,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ),
        if (upcoming.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              140,
            ),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: Text(
                  'No upcoming tracks in queue.',
                  style: textTheme.bodyMedium,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              140,
            ),
            sliver: SliverReorderableList(
              itemCount: upcoming.length,
              onReorder: (oldLocal, newLocal) {
                final oldGlobal = currentIdx + 1 + oldLocal;
                final newGlobal = currentIdx + 1 + newLocal;
                bloc.add(
                  PulseEvent.reorderQueue(
                    oldIndex: oldGlobal,
                    newIndex: newGlobal,
                  ),
                );
              },
              itemBuilder: (context, localIndex) {
                final globalIndex = currentIdx + 1 + localIndex;
                final track = upcoming[localIndex];
                return _UpcomingQueueItem(
                  key: ValueKey('queue-${track.id}-$globalIndex'),
                  track: track,
                  displayIndex: localIndex + 1,
                  reorderIndex: localIndex,
                  onTap: () => bloc.add(PulseEvent.playQueueIndex(globalIndex)),
                  onRemove: () =>
                      bloc.add(PulseEvent.removeFromQueue(globalIndex)),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _UpcomingQueueItem extends StatelessWidget {
  const _UpcomingQueueItem({
    super.key,
    required this.track,
    required this.displayIndex,
    required this.reorderIndex,
    required this.onTap,
    required this.onRemove,
  });

  final Track track;
  final int displayIndex;
  final int reorderIndex;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;
    final unavailable = !track.hasPreview;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Dismissible(
        key: ValueKey('dismiss-${track.id}-$displayIndex'),
        direction: DismissDirection.endToStart,
        background: _RemoveBackground(c: c),
        onDismissed: (_) => onRemove(),
        child: Material(
          color: c.surface,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            onTap: unavailable ? null : onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.border.withValues(alpha: 0.7)),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    child: Text(
                      displayIndex.toString().padLeft(2, '0'),
                      style: textTheme.bodySmall?.copyWith(color: c.textMuted),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  PulseArtwork(
                    url: track.artworkUrl,
                    size: 44,
                    borderRadius: 10,
                    dimmed: unavailable,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          track.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleMedium?.copyWith(
                            color: unavailable ? c.textMuted : c.textPrimary,
                          ),
                        ),
                        Text(
                          unavailable ? 'Preview unavailable' : track.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: unavailable ? c.textMuted : c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ReorderableDragStartListener(
                    index: reorderIndex,
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: Icon(
                        Icons.drag_indicator_rounded,
                        color: c.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: c.textMuted),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _RemoveBackground extends StatelessWidget {
  const _RemoveBackground({required this.c});

  final PulseColors c;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: c.danger,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline_rounded, color: Colors.white),
          SizedBox(width: 6),
          Text(
            'REMOVE',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
