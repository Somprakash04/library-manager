import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../providers/seat_provider.dart';
import 'seat_ui_helpers.dart';

class AddSingleSeatDialog extends ConsumerStatefulWidget {
  final Section section;

  const AddSingleSeatDialog({super.key, required this.section});

  @override
  ConsumerState<AddSingleSeatDialog> createState() =>
      _AddSingleSeatDialogState();
}

class _AddSingleSeatDialogState extends ConsumerState<AddSingleSeatDialog> {
  final _formKey = GlobalKey<FormState>();
  final _seatNumberController = TextEditingController();
  final _rowController = TextEditingController(text: '1');
  final _colController = TextEditingController(text: '1');

  SeatType _seatType = SeatType.standard;
  bool _hasPowerSocket = true;
  bool _hasLocker = false;

  @override
  void dispose() {
    _seatNumberController.dispose();
    _rowController.dispose();
    _colController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final created = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .createSeat(
          CreateSeatRequest(
            sectionId: widget.section.id,
            seatNumber: _seatNumberController.text.trim(),
            rowIndex: int.parse(_rowController.text.trim()) - 1,
            colIndex: int.parse(_colController.text.trim()) - 1,
            seatType: _seatType,
            hasPowerSocket: _hasPowerSocket,
            hasLocker: _hasLocker,
          ),
        );

    if (created != null && mounted) {
      Navigator.of(context).pop(created);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(seatLayoutNotifierProvider).isSubmitting;

    return AlertDialog(
      title: Text('Add Seat to ${widget.section.name}'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _seatNumberController,
                  label: 'Seat Number / Label',
                  hint: 'A-01',
                  prefixIcon: Icons.event_seat_outlined,
                  validator: (v) =>
                      FormValidators.requiredField(v, 'Seat number'),
                  enabled: !isSubmitting,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: _rowController,
                        label: 'Row (1-based)',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1) return 'Min 1';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        controller: _colController,
                        label: 'Column (1-based)',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1) return 'Min 1';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<SeatType>(
                  initialValue: _seatType,
                  decoration: const InputDecoration(labelText: 'Seat Type'),
                  items: SeatType.values
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(SeatUiHelpers.seatTypeLabel(t)),
                        ),
                      )
                      .toList(),
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _seatType = v ?? _seatType),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Power Socket'),
                  value: _hasPowerSocket,
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _hasPowerSocket = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Personal Locker'),
                  value: _hasLocker,
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _hasLocker = v),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        SizedBox(
          width: 130,
          child: AppPrimaryButton(
            label: 'Add Seat',
            isLoading: isSubmitting,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }
}

class BulkCreateSeatsDialog extends ConsumerStatefulWidget {
  final Section section;

  const BulkCreateSeatsDialog({super.key, required this.section});

  @override
  ConsumerState<BulkCreateSeatsDialog> createState() =>
      _BulkCreateSeatsDialogState();
}

class _BulkCreateSeatsDialogState extends ConsumerState<BulkCreateSeatsDialog> {
  final _formKey = GlobalKey<FormState>();
  final _prefixController = TextEditingController(text: 'A');
  final _startNumController = TextEditingController(text: '1');
  late final TextEditingController _rowsController;
  late final TextEditingController _colsController;

  SeatType _seatType = SeatType.standard;
  bool _hasPowerSocket = true;
  bool _hasLocker = false;

  @override
  void initState() {
    super.initState();
    _rowsController = TextEditingController(
      text: widget.section.gridRows.toString(),
    );
    _colsController = TextEditingController(
      text: widget.section.gridColumns.toString(),
    );
  }

  @override
  void dispose() {
    _prefixController.dispose();
    _startNumController.dispose();
    _rowsController.dispose();
    _colsController.dispose();
    super.dispose();
  }

  int get _previewCount {
    final r = int.tryParse(_rowsController.text.trim()) ?? 0;
    final c = int.tryParse(_colsController.text.trim()) ?? 0;
    return r > 0 && c > 0 ? r * c : 0;
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final created = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .bulkCreateSeats(
          BulkCreateSeatsRequest(
            sectionId: widget.section.id,
            prefix: _prefixController.text.trim(),
            rows: int.parse(_rowsController.text.trim()),
            columns: int.parse(_colsController.text.trim()),
            startNumber: int.parse(_startNumController.text.trim()),
            seatType: _seatType,
            hasPowerSocket: _hasPowerSocket,
            hasLocker: _hasLocker,
          ),
        );

    if (created != null && mounted) {
      Navigator.of(context).pop(created);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(seatLayoutNotifierProvider).isSubmitting;

    return AlertDialog(
      title: Text('Bulk Generate Grid • ${widget.section.name}'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: _prefixController,
                        label: 'Prefix',
                        hint: 'A',
                        validator: (v) =>
                            FormValidators.requiredField(v, 'Prefix'),
                        enabled: !isSubmitting,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        controller: _startNumController,
                        label: 'Start #',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1) return 'Min 1';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: _rowsController,
                        label: 'Rows',
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1 || n > 30) return '1–30';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        controller: _colsController,
                        label: 'Columns',
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1 || n > 30) return '1–30';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<SeatType>(
                  initialValue: _seatType,
                  decoration: const InputDecoration(labelText: 'Seat Type'),
                  items: SeatType.values
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(SeatUiHelpers.seatTypeLabel(t)),
                        ),
                      )
                      .toList(),
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _seatType = v ?? _seatType),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Power Socket on all seats'),
                  value: _hasPowerSocket,
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _hasPowerSocket = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Locker included'),
                  value: _hasLocker,
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _hasLocker = v),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Will generate $_previewCount seats (${_prefixController.text.trim().toUpperCase()}-01 …)',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        SizedBox(
          width: 150,
          child: AppPrimaryButton(
            label: 'Generate $_previewCount',
            isLoading: isSubmitting,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }
}
