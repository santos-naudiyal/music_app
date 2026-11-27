import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/pulse_bloc.dart';
import '../models/track.dart';
import '../services/itunes_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/motion_widgets.dart';
import '../widgets/status_card.dart';
import '../widgets/track_row.dart';

enum _SearchState { idle, results, empty, error, rateLimited }

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;
  int _latestRequestId = 0;

  _SearchState _state = _SearchState.idle;
  bool _isFetching = false;
  List<Track> _results = [];
  String _errorMessage = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      _latestRequestId++;
      setState(() {
        _state = _SearchState.idle;
        _isFetching = false;
        _results = [];
        _errorMessage = '';
      });
      return;
    }

    // Invalidate any in-flight older request immediately when a new query is entered.
    _latestRequestId++;
    setState(() {
      _isFetching = true;
      _errorMessage = '';
      if (_state == _SearchState.idle ||
          _state == _SearchState.error ||
          _state == _SearchState.rateLimited) {
        _state = _SearchState.results;
      }
    });

    _debounce = Timer(const Duration(milliseconds: 400), () {
      _executeSearch(trimmed, saveRecent: false);
    });
  }

  Future<void> _executeSearch(String query, {bool saveRecent = true}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final requestId = ++_latestRequestId;
    final bloc = context.read<PulseBloc>();

    if (saveRecent) {
      bloc.add(PulseEvent.addRecentSearch(trimmed));
    }

    setState(() {
      _isFetching = true;
      _errorMessage = '';
      if (_results.isEmpty) {
        _state = _SearchState.results;
      }
    });

    try {
      final tracks = await bloc.api.searchTracks(trimmed);
      // Out-of-order response guard: discard if a newer query was issued.
      if (!mounted || requestId != _latestRequestId) return;

      setState(() {
        _isFetching = false;
        _results = tracks;
        _state = tracks.isEmpty ? _SearchState.empty : _SearchState.results;
      });
    } on RateLimitException catch (e) {
      if (!mounted || requestId != _latestRequestId) return;
      setState(() {
        _isFetching = false;
        if (_results.isEmpty) {
          _state = _SearchState.rateLimited;
          _errorMessage = e.message;
        }
      });
    } on ApiException catch (e) {
      if (!mounted || requestId != _latestRequestId) return;
      setState(() {
        _isFetching = false;
        if (_results.isEmpty) {
          _state = _SearchState.error;
          _errorMessage = e.message;
        }
      });
    }
  }

  void _runRecentSearch(String query) {
    _debounce?.cancel();
    _textController.text = query;
    _textController.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    _focusNode.unfocus();
    _executeSearch(query, saveRecent: true);
  }

  void _fillQueryWithoutSubmit(String query) {
    _textController.text = query;
    _textController.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    _focusNode.requestFocus();
    _onQueryChanged(query);
  }

  void _clearSearch() {
    _debounce?.cancel();
    _latestRequestId++;
    _textController.clear();
    setState(() {
      _state = _SearchState.idle;
      _isFetching = false;
      _results = [];
      _errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    final isDarkMode = context.select<PulseBloc, bool>(
      (b) => b.state.isDarkMode,
    );
    final recentSearches = context.select<PulseBloc, List<String>>(
      (b) => b.state.recentSearches,
    );
    final currentTrackId = context.select<PulseBloc, int?>(
      (b) => b.state.currentTrack?.id,
    );
    final isPlaying = context.select<PulseBloc, bool>((b) => b.state.isPlaying);
    final bloc = context.read<PulseBloc>();

    final queryLower = _textController.text.trim().toLowerCase();
    final matchingSuggestions = queryLower.isEmpty
        ? const <String>[]
        : recentSearches
              .where(
                (s) =>
                    s.toLowerCase().contains(queryLower) &&
                    s.toLowerCase() != queryLower,
              )
              .take(3)
              .toList(growable: false);

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          PulseTopBar(
            sectionTitle: 'Search',
            isDarkMode: isDarkMode,
            onToggleTheme: () => bloc.add(const PulseEvent.toggleTheme()),
          ),
          // Search input bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Container(
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.border),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _textController,
                    focusNode: _focusNode,
                    onChanged: _onQueryChanged,
                    onSubmitted: (v) {
                      _debounce?.cancel();
                      _executeSearch(v, saveRecent: true);
                    },
                    textInputAction: TextInputAction.search,
                    style: textTheme.titleMedium,
                    decoration: InputDecoration(
                      hintText: 'Search artists, songs, or albums...',
                      hintStyle: textTheme.bodyMedium?.copyWith(
                        color: c.textMuted,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 14,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: c.textSecondary,
                      ),
                      suffixIcon: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _textController,
                        builder: (_, value, _) {
                          if (value.text.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return IconButton(
                            onPressed: _clearSearch,
                            constraints: const BoxConstraints(
                              minWidth: 48,
                              minHeight: 48,
                            ),
                            tooltip: 'Clear search',
                            icon: Icon(
                              Icons.close_rounded,
                              color: c.textSecondary,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: _isFetching ? 2.5 : 0,
                    child: _isFetching
                        ? LinearProgressIndicator(
                            minHeight: 2.5,
                            color: c.primary,
                            backgroundColor: c.primary.withValues(alpha: 0.15),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                // YouTube-style matching history suggestions while typing
                if (matchingSuggestions.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    sliver: SliverList.builder(
                      itemCount: matchingSuggestions.length,
                      itemBuilder: (context, index) {
                        final suggestion = matchingSuggestions[index];
                        return ListTile(
                          dense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                          ),
                          leading: Icon(
                            Icons.history_rounded,
                            size: 20,
                            color: c.textMuted,
                          ),
                          title: Text(
                            suggestion,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              Icons.north_west_rounded,
                              size: 18,
                              color: c.textSecondary,
                            ),
                            tooltip: 'Fill search',
                            onPressed: () =>
                                _fillQueryWithoutSubmit(suggestion),
                          ),
                          onTap: () => _runRecentSearch(suggestion),
                        );
                      },
                    ),
                  ),
                // Recent search chips when idle
                if (_state == _SearchState.idle && recentSearches.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Recent Searches',
                                style: textTheme.titleMedium,
                              ),
                              TextButton(
                                onPressed: () => bloc.add(
                                  const PulseEvent.clearRecentSearches(),
                                ),
                                child: Text(
                                  'Clear all',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: c.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: recentSearches.map((query) {
                              return InputChip(
                                label: Text(query),
                                onPressed: () => _runRecentSearch(query),
                                onDeleted: () => bloc.add(
                                  PulseEvent.removeRecentSearch(query),
                                ),
                                deleteIconColor: c.textMuted,
                                backgroundColor: c.surface,
                                side: BorderSide(color: c.border),
                                labelStyle: textTheme.bodySmall?.copyWith(
                                  color: c.textPrimary,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ..._buildStateSlivers(
                  context,
                  bloc,
                  currentTrackId: currentTrackId,
                  isPlaying: isPlaying,
                ),
                const SliverPadding(padding: EdgeInsets.only(bottom: 140)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStateSlivers(
    BuildContext context,
    PulseBloc bloc, {
    required int? currentTrackId,
    required bool isPlaying,
  }) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    switch (_state) {
      case _SearchState.idle:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: StatusCard(
                icon: Icons.travel_explore_rounded,
                title: 'Discover iTunes Music',
                message: 'Type to search 30-second song previews on iTunes.',
                footer: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.center,
                  children: ['Daft Punk', 'The Weeknd', 'Radiohead', 'Kavinsky']
                      .map(
                        (artist) => ActionChip(
                          label: Text(artist),
                          onPressed: () => _runRecentSearch(artist),
                          backgroundColor: c.surfaceElevated,
                          side: BorderSide(color: c.border),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ];

      case _SearchState.results:
        if (_results.isEmpty && _isFetching) {
          return [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Top Matches', style: textTheme.titleLarge),
                        const SizedBox(width: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: c.primary.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '• Searching',
                            style: textTheme.bodySmall?.copyWith(
                              color: c.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const TrackRowSkeleton(count: 5),
                  ],
                ),
              ),
            ),
          ];
        }

        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Top Matches', style: textTheme.titleLarge),
                    Text(
                      _isFetching ? 'Updating...' : '${_results.length} tracks',
                      style: textTheme.bodySmall?.copyWith(
                        color: _isFetching ? c.primary : c.accentCyan,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverList.builder(
              itemCount: _results.length,
              itemBuilder: (context, index) {
                final track = _results[index];
                final isCurrent = currentTrackId == track.id;
                return Builder(
                  key: ValueKey(track.id),
                  builder: (context) {
                    final isFav = context.select<PulseBloc, bool>(
                      (b) => b.state.isFavourite(track),
                    );
                    return TrackRow(
                      track: track,
                      isCurrent: isCurrent,
                      isPlaying: isCurrent && isPlaying,
                      isFavourite: isFav,
                      onTap: () {
                        final query = _textController.text.trim();
                        if (query.isNotEmpty) {
                          bloc.add(PulseEvent.addRecentSearch(query));
                        }
                        bloc.add(
                          PulseEvent.playFromList(
                            tracks: _results,
                            index: index,
                            sourceName: 'Search: $query',
                          ),
                        );
                      },
                      onToggleFavourite: () =>
                          bloc.add(PulseEvent.toggleFavourite(track)),
                    );
                  },
                );
              },
            ),
          ),
        ];

      case _SearchState.empty:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: StatusCard(
                icon: Icons.music_off_rounded,
                iconColor: c.textMuted,
                title: 'No results found',
                message:
                    'We could not find any songs matching "${_textController.text.trim()}".',
              ),
            ),
          ),
        ];

      case _SearchState.rateLimited:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: StatusCard(
                icon: Icons.hourglass_bottom_rounded,
                iconColor: c.warning,
                borderColor: c.warning.withValues(alpha: 0.6),
                badge: 'HTTP 403 • Rate Limited',
                title: 'Request limit reached',
                message:
                    '$_errorMessage Your queue and local favourites are unaffected.',
                actionLabel: 'Retry Search',
                fullWidthAction: true,
                onAction: () =>
                    _executeSearch(_textController.text, saveRecent: false),
              ),
            ),
          ),
        ];

      case _SearchState.error:
        return [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: StatusCard(
                icon: Icons.cloud_off_rounded,
                iconColor: c.danger,
                borderColor: c.danger.withValues(alpha: 0.5),
                title: 'Search failed',
                message: _errorMessage,
                actionLabel: 'Retry',
                onAction: () =>
                    _executeSearch(_textController.text, saveRecent: false),
              ),
            ),
          ),
        ];
    }
  }
}
