import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Formats a [Duration] as `m:ss` (e.g. `0:14`, `0:30`).
String formatDuration(Duration d) {
  final totalSeconds = d.inSeconds.clamp(0, 35999);
  final minutes = totalSeconds ~/ 60;
  final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

/// Animated 3-bar equaliser indicator for the currently playing track row.
class PulseEqualizerBars extends StatefulWidget {
  const PulseEqualizerBars({
    super.key,
    required this.isPlaying,
    this.color,
    this.size = 18,
  });

  final bool isPlaying;
  final Color? color;
  final double size;

  @override
  State<PulseEqualizerBars> createState() => _PulseEqualizerBarsState();
}

class _PulseEqualizerBarsState extends State<PulseEqualizerBars>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant PulseEqualizerBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isPlaying && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final barColor = widget.color ?? context.pulseColors.primary;
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) {
          final t = widget.isPlaying ? _controller.value : 0.2;
          final h1 = 0.35 + 0.65 * t;
          final h2 = 0.9 - 0.55 * t;
          final h3 = 0.45 + 0.55 * (1 - t);
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _Bar(
                heightFactor: h1,
                color: barColor,
                width: widget.size * 0.22,
              ),
              _Bar(
                heightFactor: h2,
                color: barColor,
                width: widget.size * 0.22,
              ),
              _Bar(
                heightFactor: h3,
                color: barColor,
                width: widget.size * 0.22,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.heightFactor,
    required this.color,
    required this.width,
  });

  final double heightFactor;
  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: heightFactor.clamp(0.2, 1.0),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

/// Heart button with a springy "pop" animation when toggled.
class AnimatedHeartButton extends StatefulWidget {
  const AnimatedHeartButton({
    super.key,
    required this.isFavourite,
    required this.onPressed,
    this.size = 22,
  });

  final bool isFavourite;
  final VoidCallback onPressed;
  final double size;

  @override
  State<AnimatedHeartButton> createState() => _AnimatedHeartButtonState();
}

class _AnimatedHeartButtonState extends State<AnimatedHeartButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(covariant AnimatedHeartButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFavourite && !oldWidget.isFavourite) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    return IconButton(
      onPressed: widget.onPressed,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      tooltip: widget.isFavourite
          ? 'Remove from favourites'
          : 'Add to favourites',
      icon: ScaleTransition(
        scale: _scale,
        child: Icon(
          widget.isFavourite
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          color: widget.isFavourite ? c.accentPink : c.textSecondary,
          size: widget.size,
          semanticLabel: widget.isFavourite ? 'Favourited' : 'Not favourited',
        ),
      ),
    );
  }
}

/// Animated Play/Pause icon button with 48x48dp minimum touch target.
class AnimatedPlayPauseButton extends StatefulWidget {
  const AnimatedPlayPauseButton({
    super.key,
    required this.isPlaying,
    required this.onPressed,
    this.iconSize = 24,
    this.backgroundColor,
    this.iconColor,
    this.diameter = 48,
  });

  final bool isPlaying;
  final VoidCallback onPressed;
  final double iconSize;
  final Color? backgroundColor;
  final Color? iconColor;
  final double diameter;

  @override
  State<AnimatedPlayPauseButton> createState() =>
      _AnimatedPlayPauseButtonState();
}

class _AnimatedPlayPauseButtonState extends State<AnimatedPlayPauseButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      value: widget.isPlaying ? 1.0 : 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant AnimatedPlayPauseButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    return Semantics(
      button: true,
      label: widget.isPlaying ? 'Pause' : 'Play',
      child: Material(
        color: widget.backgroundColor ?? c.primary,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: widget.onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: widget.diameter < 48 ? 48 : widget.diameter,
            height: widget.diameter < 48 ? 48 : widget.diameter,
            child: Center(
              child: AnimatedIcon(
                icon: AnimatedIcons.play_pause,
                progress: _controller,
                size: widget.iconSize,
                color: widget.iconColor ?? c.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Smooth pulsing shimmer skeleton for loading states.
class TrackRowSkeleton extends StatefulWidget {
  const TrackRowSkeleton({super.key, this.count = 5});

  final int count;

  @override
  State<TrackRowSkeleton> createState() => _TrackRowSkeletonState();
}

class _TrackRowSkeletonState extends State<TrackRowSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, _) {
        final alpha = 0.4 + 0.35 * _controller.value;
        return Column(
          children: List.generate(widget.count, (index) {
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: c.border.withValues(alpha: 0.6)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: c.surfaceElevated.withValues(alpha: alpha),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 14,
                          width: double.infinity,
                          margin: const EdgeInsets.only(right: 48),
                          decoration: BoxDecoration(
                            color: c.surfaceElevated.withValues(alpha: alpha),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 11,
                          width: 140,
                          decoration: BoxDecoration(
                            color: c.surfaceElevated.withValues(alpha: alpha),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}

/// Top brand header matching the Pulse reference screens.
class PulseTopBar extends StatelessWidget {
  const PulseTopBar({
    super.key,
    required this.sectionTitle,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final String sectionTitle;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [c.primary, c.primaryDeep],
              ),
            ),
            child: const Icon(
              Icons.bar_chart_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Pulse',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const Spacer(),
          Text(
            sectionTitle,
            style: textTheme.bodyMedium?.copyWith(
              color: c.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          IconButton(
            onPressed: onToggleTheme,
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            icon: Icon(
              isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              size: 20,
              color: c.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
