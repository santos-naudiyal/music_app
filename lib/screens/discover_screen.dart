import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/pulse_bloc.dart';
import '../models/track.dart';
import '../services/itunes_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/motion_widgets.dart';
import '../widgets/pulse_artwork.dart';
import '../widgets/status_card.dart';
import '../widgets/track_row.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  static const _categories = [
    'All',
    'Electronic',
    'Chill',
    'Pop',
    'Rock',
    'Hip-Hop',
  ];

  String _selectedCategory = 'All';
  List<Track> _tracks = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _isRateLimited = false;

  @override
  void initState() {
    super.initState();
    _loadFeed();
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Future<void> _loadFeed({bool forceRefresh = false}) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isRateLimited = false;
    });

    try {
      final api = context.read<PulseBloc>().api;
      final results = await api.fetchDiscoverTracks(
        category: _selectedCategory,
        forceRefresh: forceRefresh,
      );
      if (!mounted) return;
      setState(() {
        _tracks = results;
        _isLoading = false;
      });
    } on RateLimitException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _isRateLimited = true;
        _errorMessage = e.message;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = e.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    final isDarkMode = context.select<PulseBloc, bool>(
      (b) => b.state.isDarkMode,
    );
    final currentTrackId = context.select<PulseBloc, int?>(
      (b) => b.state.currentTrack?.id,
    );
    final isPlaying = context.select<PulseBloc, bool>((b) => b.state.isPlaying);
    final bloc = context.read<PulseBloc>();

    final featured = _tracks.take(6).toList();
    final trending = _tracks.length > 6 ? _tracks.sublist(6) : _tracks;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          PulseTopBar(
            sectionTitle: 'Discover',
            isDarkMode: isDarkMode,
            onToggleTheme: () => bloc.add(const PulseEvent.toggleTheme()),
          ),
          Expanded(
            child: RefreshIndicator(
              color: c.primary,
              backgroundColor: c.surfaceElevated,
              onRefresh: () => _loadFeed(forceRefresh: true),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.xs,
                      AppSpacing.lg,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_greeting(), style: textTheme.headlineMedium),
                          const SizedBox(height: 2),
                          Text(
                            '30-second iTunes previews',
                            style: textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          // Mood / genre filter chips
                          SizedBox(
                            height: 40,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _categories.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: AppSpacing.sm),
                              itemBuilder: (context, index) {
                                final cat = _categories[index];
                                final selected = cat == _selectedCategory;
                                return ChoiceChip(
                                  label: Text(cat),
                                  selected: selected,
                                  showCheckmark: false,
                                  onSelected: (_) {
                                    if (cat == _selectedCategory) return;
                                    setState(() => _selectedCategory = cat);
                                    _loadFeed();
                                  },
                                  backgroundColor: c.surface,
                                  selectedColor: c.primary,
                                  side: BorderSide(
                                    color: selected ? c.primary : c.border,
                                  ),
                                  labelStyle: textTheme.bodySmall?.copyWith(
                                    color: selected
                                        ? c.onPrimary
                                        : c.textSecondary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                        ],
                      ),
                    ),
                  ),
                  if (_isLoading && _tracks.isEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Heavy Rotation', style: textTheme.titleLarge),
                            const SizedBox(height: AppSpacing.md),
                            const TrackRowSkeleton(count: 5),
                          ],
                        ),
                      ),
                    )
                  else if (_errorMessage != null && _tracks.isEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: StatusCard(
                          icon: _isRateLimited
                              ? Icons.hourglass_bottom_rounded
                              : Icons.wifi_off_rounded,
                          iconColor: _isRateLimited ? c.warning : c.danger,
                          borderColor:
                              (_isRateLimited ? c.warning : c.danger)
                                  .withValues(alpha: 0.5),
                          title: _isRateLimited
                              ? 'Request limit reached'
                              : 'Could not load Discover',
                          message: _errorMessage!,
                          actionLabel: 'Retry',
                          onAction: _loadFeed,
                        ),
                      ),
                    )
                  else ...[
                    // Section 1: Horizontal carousel of large artwork cards
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Heavy Rotation',
                                  style: textTheme.titleLarge,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: c.surfaceElevated,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'CURATED',
                                    style: textTheme.bodySmall?.copyWith(
                                      fontSize: 10,
                                      letterSpacing: 0.8,
                                      color: c.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            SizedBox(
                              height: 244,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: featured.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: AppSpacing.md),
                                itemBuilder: (context, index) {
                                  final track = featured[index];
                                  final isCurrent = currentTrackId == track.id;
                                  return _FeaturedCard(
                                    track: track,
                                    isCurrent: isCurrent,
                                    isPlaying: isCurrent && isPlaying,
                                    onTap: () => bloc.add(
                                      PulseEvent.playFromList(
                                        tracks: _tracks,
                                        index: index,
                                        sourceName: 'Heavy Rotation',
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            // Section 2 header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Trending Tracks',
                                        style: textTheme.titleLarge,
                                      ),
                                      Text(
                                        '30-second audio previews',
                                        style: textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      _loadFeed(forceRefresh: true),
                                  constraints: const BoxConstraints(
                                    minWidth: 48,
                                    minHeight: 48,
                                  ),
                                  tooltip: 'Refresh feed',
                                  icon: Icon(
                                    Icons.refresh_rounded,
                                    color: c.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                          ],
                        ),
                      ),
                    ),
                    // Section 2: Lazy-built vertical list of tracks
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      sliver: SliverList.builder(
                        itemCount: trending.length,
                        itemBuilder: (context, idx) {
                          final track = trending[idx];
                          final fullListIndex = _tracks.length > 6
                              ? idx + 6
                              : idx;
                          final isCurrent = currentTrackId == track.id;
                          return Builder(
                            key: ValueKey(track.id),
                            builder: (context) {
                              final isFav = context.select<PulseBloc, bool>(
                                (b) => b.state.isFavourite(track),
                              );
                              return TrackRow(
                                track: track,
                                indexNumber: idx + 1,
                                isCurrent: isCurrent,
                                isPlaying: isCurrent && isPlaying,
                                isFavourite: isFav,
                                showPreviewTag: false,
                                onTap: () => bloc.add(
                                  PulseEvent.playFromList(
                                    tracks: _tracks,
                                    index: fullListIndex,
                                    sourceName: 'Trending on iTunes',
                                  ),
                                ),
                                onToggleFavourite: () =>
                                    bloc.add(PulseEvent.toggleFavourite(track)),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                  const SliverPadding(padding: EdgeInsets.only(bottom: 140)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({
    required this.track,
    required this.isCurrent,
    required this.isPlaying,
    required this.onTap,
  });

  final Track track;
  final bool isCurrent;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 172,
      child: Material(
        color: c.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: track.hasPreview ? onTap : null,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isCurrent
                    ? c.primary.withValues(alpha: 0.5)
                    : c.border.withValues(alpha: 0.7),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    PulseArtwork(
                      url: track.highResArtworkUrl,
                      size: 154,
                      borderRadius: 14,
                      dimmed: !track.hasPreview,
                    ),
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isCurrent ? c.primary : c.surfaceElevated,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Icon(
                          isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: isCurrent ? c.onPrimary : c.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  track.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    color: isCurrent ? c.primary : c.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  track.artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: c.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
