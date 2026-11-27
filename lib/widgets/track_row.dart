import 'package:flutter/material.dart';

import '../models/track.dart';
import '../theme/app_theme.dart';
import 'motion_widgets.dart';
import 'pulse_artwork.dart';

/// Reusable track row matching the Pulse dark card aesthetic.
class TrackRow extends StatelessWidget {
  const TrackRow({
    super.key,
    required this.track,
    required this.isCurrent,
    required this.isPlaying,
    required this.isFavourite,
    required this.onTap,
    required this.onToggleFavourite,
    this.indexNumber,
    this.showPreviewTag = true,
  });

  final Track track;
  final bool isCurrent;
  final bool isPlaying;
  final bool isFavourite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavourite;
  final int? indexNumber;
  final bool showPreviewTag;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;
    final unavailable = !track.hasPreview;

    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Material(
          color: isCurrent ? c.surfaceHighlight : c.surface,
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
                border: Border.all(
                  color: isCurrent
                      ? c.primary.withValues(alpha: 0.45)
                      : c.border.withValues(alpha: 0.7),
                ),
              ),
              child: Row(
                children: [
                  if (indexNumber != null) ...[
                    SizedBox(
                      width: 24,
                      child: Center(
                        child: isCurrent
                            ? PulseEqualizerBars(isPlaying: isPlaying, size: 16)
                            : Text(
                                indexNumber!.toString().padLeft(2, '0'),
                                style: textTheme.bodySmall?.copyWith(
                                  color: c.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ] else if (isCurrent) ...[
                    PulseEqualizerBars(isPlaying: isPlaying, size: 16),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  PulseArtwork(
                    url: track.artworkUrl,
                    size: 48,
                    borderRadius: 10,
                    dimmed: unavailable,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                track.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  color: unavailable
                                      ? c.textMuted
                                      : (isCurrent ? c.primary : c.textPrimary),
                                ),
                              ),
                            ),
                            if (track.isExplicit) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1,
                                ),
                                decoration: BoxDecoration(
                                  color: c.surfaceElevated,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'E',
                                  style: textTheme.bodySmall?.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          track.album.isNotEmpty
                              ? '${track.artist} • ${track.album}'
                              : track.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: unavailable ? c.textMuted : c.textSecondary,
                          ),
                        ),
                        if (unavailable) ...[
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: c.surfaceElevated,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'Preview unavailable',
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                color: c.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ] else if (showPreviewTag) ...[
                          const SizedBox(height: 3),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.volume_up_rounded,
                                size: 12,
                                color: c.accentCyan,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '30s Preview',
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: c.accentCyan,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (unavailable)
                    const SizedBox(
                      width: 48,
                      height: 48,
                      child: Icon(Icons.block_rounded, size: 18),
                    )
                  else
                    AnimatedHeartButton(
                      isFavourite: isFavourite,
                      onPressed: onToggleFavourite,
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
