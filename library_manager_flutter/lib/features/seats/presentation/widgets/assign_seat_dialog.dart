import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/errors/app_failure.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/feedback_banner.dart';
import '../providers/seat_provider.dart';
import 'seat_ui_helpers.dart';

/// Dialog for assigning an active student membership to a seat for a specific shift.
class AssignSeatDialog extends ConsumerStatefulWidget {
  final SeatDetailResponse detail;

  const AssignSeatDialog({super.key, required this.detail});

  @override
  ConsumerState<AssignSeatDialog> createState() => _AssignSeatDialogState();
}

class _AssignSeatDialogState extends ConsumerState<AssignSeatDialog> {
  final _notesController = TextEditingController();

  List<AssignableMembershipInfo>? _memberships;
  String? _loadError;
  UuidValue? _selectedMembershipId;
  late ShiftTiming _selectedShift;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _selectedShift = _firstAvailableShift();
    _loadMemberships();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  bool _isShiftAvailable(ShiftTiming shift) {
    final active = widget.detail.activeAssignments.map(
      (a) => a.assignment.shiftTiming,
    );
    if (active.isEmpty) return true;
    if (shift == ShiftTiming.fullDay) return false;
    return !active.any((s) => s == ShiftTiming.fullDay || s == shift);
  }

  ShiftTiming _firstAvailableShift() {
    for (final shift in ShiftTiming.values) {
      if (_isShiftAvailable(shift)) return shift;
    }
    return ShiftTiming.fullDay;
  }

  Future<void> _loadMemberships() async {
    try {
      final list = await ref
          .read(seatLayoutNotifierProvider.notifier)
          .fetchAssignableMemberships();
      if (!mounted) return;
      setState(() {
        _memberships = list;
        if (list.isNotEmpty) {
          _selectedMembershipId = list.first.membershipId;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadError = AppFailure.fromError(e).message);
    }
  }

  Future<void> _submit() async {
    final membershipId = _selectedMembershipId;
    if (membershipId == null) return;
    setState(() {
      _isSubmitting = true;
      _loadError = null;
    });

    final updated = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .assignSeat(
          AssignSeatRequest(
            seatId: widget.detail.seat.id,
            studentMembershipId: membershipId,
            shiftTiming: _selectedShift,
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          ),
        );

    if (!mounted) return;
    if (updated != null) {
      Navigator.of(context).pop(updated);
    } else {
      setState(() {
        _isSubmitting = false;
        _loadError = ref.read(seatLayoutNotifierProvider).errorMessage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final memberships = _memberships;

    return AlertDialog(
      title: Text('Assign Seat ${widget.detail.seat.seatNumber}'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_loadError != null) ...[
                FeedbackBanner(message: _loadError!, type: FeedbackType.error),
                const SizedBox(height: 12),
              ],
              if (memberships == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (memberships.isEmpty)
                const FeedbackBanner(
                  message:
                      'No active student memberships found in this branch yet. Register students & fee memberships in Phases 6–7 to assign seats.',
                  type: FeedbackType.info,
                )
              else ...[
                DropdownButtonFormField<UuidValue>(
                  initialValue: _selectedMembershipId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Active Student Membership',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  items: memberships
                      .map(
                        (m) => DropdownMenuItem(
                          value: m.membershipId,
                          child: Text(
                            '${m.studentName} • ${m.planName} (${m.studentPhone})',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: _isSubmitting
                      ? null
                      : (v) => setState(() => _selectedMembershipId = v),
                ),
                const SizedBox(height: 14),
                Text(
                  'Shift Timing',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ShiftTiming.values.map((shift) {
                    final available = _isShiftAvailable(shift);
                    return ChoiceChip(
                      label: Text(SeatUiHelpers.shiftLabel(shift)),
                      selected: _selectedShift == shift,
                      onSelected: available && !_isSubmitting
                          ? (_) => setState(() => _selectedShift = shift)
                          : null,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _notesController,
                  label: 'Notes (optional)',
                  hint: 'Locker key issued, quiet desk preference...',
                  prefixIcon: Icons.notes_rounded,
                  enabled: !_isSubmitting,
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        if (memberships != null && memberships.isNotEmpty)
          SizedBox(
            width: 150,
            child: AppPrimaryButton(
              label: 'Assign Seat',
              isLoading: _isSubmitting,
              onPressed: _submit,
            ),
          ),
      ],
    );
  }
}
