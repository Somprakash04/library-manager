import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../shared/widgets/feedback_banner.dart';
import '../providers/seat_provider.dart';
import 'assign_seat_dialog.dart';
import 'seat_ui_helpers.dart';

/// Bottom sheet / modal view displaying live details and actions for a seat.
class SeatDetailSheet extends ConsumerWidget {
  final SeatDetailResponse detail;

  const SeatDetailSheet({super.key, required this.detail});

  bool get _canAssign {
    final seat = detail.seat;
    if (seat.status == SeatStatus.maintenance ||
        seat.status == SeatStatus.reserved) {
      return false;
    }
    return detail.activeAssignments.every(
      (a) => a.assignment.shiftTiming != ShiftTiming.fullDay,
    );
  }

  Future<void> _handleRelease(
    BuildContext context,
    WidgetRef ref,
    UuidValue assignmentId,
  ) async {
    final updated = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .releaseSeat(
          ReleaseSeatRequest(
            seatId: detail.seat.id,
            assignmentId: assignmentId,
          ),
        );
    if (!context.mounted) return;
    if (updated != null) {
      Navigator.of(context).pop();
      context.showFeedbackSnackBar(
        'Released seat ${detail.seat.seatNumber}.',
        type: FeedbackType.success,
      );
    }
  }

  Future<void> _handleToggleMaintenance(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final nextStatus = detail.seat.status == SeatStatus.maintenance
        ? SeatStatus.vacant
        : SeatStatus.maintenance;

    final updated = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .updateSeat(
          UpdateSeatRequest(
            seatId: detail.seat.id,
            status: nextStatus,
          ),
        );

    if (!context.mounted) return;
    if (updated != null) {
      Navigator.of(context).pop();
      context.showFeedbackSnackBar(
        nextStatus == SeatStatus.maintenance
            ? 'Seat ${detail.seat.seatNumber} marked unavailable.'
            : 'Seat ${detail.seat.seatNumber} restored to vacant.',
        type: FeedbackType.info,
      );
    }
  }

  Future<void> _handleDelete(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove Seat ${detail.seat.seatNumber}?'),
        content: const Text(
          'This seat will be removed from the active floor layout.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;

    final ok = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .deleteSeat(detail.seat.id);
    if (!context.mounted) return;
    if (ok) {
      Navigator.of(context).pop();
      context.showFeedbackSnackBar(
        'Removed seat ${detail.seat.seatNumber}.',
        type: FeedbackType.info,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seat = detail.seat;
    final state = ref.watch(seatLayoutNotifierProvider);
    final theme = Theme.of(context);
    final palette = SeatUiHelpers.statusPalette(seat.status, theme.colorScheme);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: palette.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: palette.border),
                    ),
                    child: Icon(
                      SeatUiHelpers.seatTypeIcon(seat.seatType),
                      color: palette.foreground,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Seat ${seat.seatNumber}',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '${detail.floor.name} • ${detail.section.name} • Row ${seat.rowIndex + 1}, Col ${seat.colIndex + 1}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Chip(
                    backgroundColor: palette.background,
                    side: BorderSide(color: palette.border),
                    label: Text(
                      SeatUiHelpers.statusLabel(seat.status),
                      style: TextStyle(
                        color: palette.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: Icon(
                      SeatUiHelpers.seatTypeIcon(seat.seatType),
                      size: 16,
                    ),
                    label: Text(SeatUiHelpers.seatTypeLabel(seat.seatType)),
                  ),
                  if (seat.hasPowerSocket)
                    const Chip(
                      avatar: Icon(Icons.bolt_rounded, size: 16),
                      label: Text('Power Socket'),
                    ),
                  if (seat.hasLocker)
                    const Chip(
                      avatar: Icon(Icons.lock_outline_rounded, size: 16),
                      label: Text('Locker Included'),
                    ),
                ],
              ),
              const Divider(height: 28),
              Text(
                'Active Shift Assignments',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              if (detail.activeAssignments.isEmpty)
                Text(
                  'No students currently assigned to this seat.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                ...detail.activeAssignments.map(
                  (info) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person_rounded),
                      ),
                      title: Text(
                        info.studentName,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${SeatUiHelpers.shiftLabel(info.assignment.shiftTiming)} • ${info.studentPhone}',
                      ),
                      trailing: OutlinedButton(
                        onPressed: state.isSubmitting
                            ? null
                            : () => _handleRelease(
                                context,
                                ref,
                                info.assignment.id,
                              ),
                        child: const Text('Release'),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  if (_canAssign)
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(160, 46),
                      ),
                      onPressed: state.isSubmitting
                          ? null
                          : () async {
                              final updated =
                                  await showDialog<SeatDetailResponse>(
                                    context: context,
                                    builder: (_) =>
                                        AssignSeatDialog(detail: detail),
                                  );
                              if (updated != null && context.mounted) {
                                Navigator.of(context).pop();
                                context.showFeedbackSnackBar(
                                  'Assigned seat ${seat.seatNumber}.',
                                  type: FeedbackType.success,
                                );
                              }
                            },
                      icon: const Icon(Icons.person_add_alt_1_rounded),
                      label: const Text('Assign Student'),
                    ),
                  if (detail.activeAssignments.isEmpty &&
                      seat.status != SeatStatus.reserved)
                    OutlinedButton.icon(
                      onPressed: state.isSubmitting
                          ? null
                          : () => _handleToggleMaintenance(context, ref),
                      icon: Icon(
                        seat.status == SeatStatus.maintenance
                            ? Icons.check_circle_outline_rounded
                            : Icons.build_outlined,
                      ),
                      label: Text(
                        seat.status == SeatStatus.maintenance
                            ? 'Mark Vacant'
                            : 'Maintenance',
                      ),
                    ),
                  if (detail.activeAssignments.isEmpty &&
                      seat.status != SeatStatus.reserved)
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.error,
                      ),
                      onPressed: state.isSubmitting
                          ? null
                          : () => _handleDelete(context, ref),
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: const Text('Remove'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
