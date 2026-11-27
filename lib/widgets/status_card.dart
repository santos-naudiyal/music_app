import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.iconColor,
    this.borderColor,
    this.badge,
    this.actionLabel,
    this.onAction,
    this.fullWidthAction = false,
    this.footer,
  });

  final IconData icon;
  final String title;
  final String message;
  final Color? iconColor;
  final Color? borderColor;
  final String? badge;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool fullWidthAction;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final textTheme = Theme.of(context).textTheme;
    final resolvedIconColor = iconColor ?? c.primary;

    final actionButton = (actionLabel != null && onAction != null)
        ? FilledButton.icon(
            onPressed: onAction,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(actionLabel!),
          )
        : null;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor ?? c.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: resolvedIconColor),
          if (badge != null) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: resolvedIconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: resolvedIconColor.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                badge!,
                style: textTheme.bodySmall?.copyWith(color: resolvedIconColor),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.xs),
          Text(
            message,
            style: textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          if (footer != null) ...[const SizedBox(height: AppSpacing.lg), footer!],
          if (actionButton != null) ...[
            const SizedBox(height: AppSpacing.lg),
            if (fullWidthAction)
              SizedBox(width: double.infinity, child: actionButton)
            else
              actionButton,
          ],
        ],
      ),
    );
  }
}
