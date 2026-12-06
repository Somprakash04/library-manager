import 'package:flutter/material.dart';
import 'package:library_manager_client/library_manager_client.dart';

import 'seat_ui_helpers.dart';

/// Interactive visual tile representing a physical seat on the floor grid.
class SeatTile extends StatelessWidget {
  final SeatDetailResponse detail;
  final VoidCallback onTap;

  const SeatTile({
    super.key,
    required this.detail,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final seat = detail.seat;
    final theme = Theme.of(context);
    final palette = SeatUiHelpers.statusPalette(seat.status, theme.colorScheme);
    final activeAssignments = detail.activeAssignments;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 112,
        height: 98,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: palette.border, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  SeatUiHelpers.seatTypeIcon(seat.seatType),
                  size: 16,
                  color: palette.foreground,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    seat.seatNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: palette.foreground,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            if (activeAssignments.isNotEmpty) ...[
              Text(
                activeAssignments.first.studentName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: palette.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                activeAssignments.length > 1
                    ? '${activeAssignments.length} shifts'
                    : SeatUiHelpers.shiftLabel(
                        activeAssignments.first.assignment.shiftTiming,
                      ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: palette.foreground.withValues(alpha: 0.8),
                  fontSize: 10,
                ),
              ),
            ] else
              Text(
                SeatUiHelpers.statusLabel(seat.status),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: palette.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (seat.hasPowerSocket)
                  Icon(
                    Icons.bolt_rounded,
                    size: 13,
                    color: palette.foreground.withValues(alpha: 0.85),
                  ),
                if (seat.hasLocker) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 12,
                    color: palette.foreground.withValues(alpha: 0.85),
                  ),
                ],
                const Spacer(),
                Text(
                  SeatUiHelpers.seatTypeLabel(seat.seatType).substring(0, 3),
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 9.5,
                    color: palette.foreground.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
