import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Displays album/track artwork with rounded corners, memory-capped decoding,
/// loading placeholder, and a designed fallback (never a broken-image icon).
class PulseArtwork extends StatelessWidget {
  const PulseArtwork({
    super.key,
    required this.url,
    required this.size,
    this.borderRadius = 12,
    this.heroTag,
    this.dimmed = false,
  });

  final String url;
  final double size;
  final double borderRadius;
  final String? heroTag;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final cachePx = (size * 2.5).round().clamp(96, 800);

    Widget content;
    if (url.trim().isEmpty) {
      content = _ArtworkFallback(size: size, borderRadius: borderRadius);
    } else {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: CachedNetworkImage(
          imageUrl: url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          memCacheWidth: cachePx,
          memCacheHeight: cachePx,
          fadeInDuration: const Duration(milliseconds: 160),
          placeholder: (_, _) => Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: c.surfaceElevated,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: Icon(
              Icons.graphic_eq_rounded,
              color: c.textMuted.withValues(alpha: 0.4),
              size: size * 0.36,
            ),
          ),
          errorWidget: (_, _, _) =>
              _ArtworkFallback(size: size, borderRadius: borderRadius),
        ),
      );
    }

    if (dimmed) {
      content = Opacity(opacity: 0.45, child: content);
    }

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: content);
    }
    return content;
  }
}

class _ArtworkFallback extends StatelessWidget {
  const _ArtworkFallback({required this.size, required this.borderRadius});

  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.primaryDeep.withValues(alpha: 0.45), c.surfaceElevated],
        ),
        border: Border.all(color: c.border),
      ),
      child: Center(
        child: Icon(
          Icons.music_note_rounded,
          color: c.primary,
          size: size * 0.4,
        ),
      ),
    );
  }
}
