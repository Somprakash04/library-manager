import 'package:flutter/material.dart';

enum FeedbackType { error, success, info }

/// Inline Material 3 feedback banner for validation/server errors or confirmations.
class FeedbackBanner extends StatelessWidget {
  final String message;
  final FeedbackType type;
  final VoidCallback? onDismiss;

  const FeedbackBanner({
    super.key,
    required this.message,
    this.type = FeedbackType.error,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (type) {
      FeedbackType.error => (
        colors.errorContainer,
        colors.onErrorContainer,
        Icons.error_outline_rounded,
      ),
      FeedbackType.success => (
        colors.primaryContainer,
        colors.onPrimaryContainer,
        Icons.check_circle_outline_rounded,
      ),
      FeedbackType.info => (
        colors.secondaryContainer,
        colors.onSecondaryContainer,
        Icons.info_outline_rounded,
      ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: fg, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: fg, size: 18),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}

/// Convenience helper for displaying consistent SnackBars.
extension ContextSnackBarExt on BuildContext {
  void showFeedbackSnackBar(
    String message, {
    FeedbackType type = FeedbackType.info,
  }) {
    final colors = Theme.of(this).colorScheme;
    final (bg, fg) = switch (type) {
      FeedbackType.error => (colors.errorContainer, colors.onErrorContainer),
      FeedbackType.success => (
        colors.primaryContainer,
        colors.onPrimaryContainer,
      ),
      FeedbackType.info => (
        colors.inverseSurface,
        colors.onInverseSurface,
      ),
    };

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: bg,
          content: Text(message, style: TextStyle(color: fg)),
        ),
      );
  }
}
