import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../providers/seat_provider.dart';

class AddFloorDialog extends ConsumerStatefulWidget {
  final int nextFloorNumber;

  const AddFloorDialog({super.key, this.nextFloorNumber = 0});

  @override
  ConsumerState<AddFloorDialog> createState() => _AddFloorDialogState();
}

class _AddFloorDialogState extends ConsumerState<AddFloorDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _numberController;
  final _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.nextFloorNumber == 0
          ? 'Ground Floor'
          : 'Floor ${widget.nextFloorNumber}',
    );
    _numberController = TextEditingController(
      text: widget.nextFloorNumber.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final created = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .createFloor(
          CreateFloorRequest(
            name: _nameController.text.trim(),
            floorNumber: int.parse(_numberController.text.trim()),
            description: _descController.text.trim().isEmpty
                ? null
                : _descController.text.trim(),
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
      title: const Text('Add Floor'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  controller: _nameController,
                  label: 'Floor Name',
                  hint: 'Ground Floor',
                  prefixIcon: Icons.layers_outlined,
                  validator: (v) =>
                      FormValidators.requiredField(v, 'Floor name'),
                  enabled: !isSubmitting,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _numberController,
                  label: 'Floor Number',
                  hint: '0 for Ground, 1 for 1st',
                  prefixIcon: Icons.numbers_rounded,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final parsed = int.tryParse(v?.trim() ?? '');
                    if (parsed == null) return 'Enter a valid floor integer.';
                    return null;
                  },
                  enabled: !isSubmitting,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _descController,
                  label: 'Description (optional)',
                  hint: 'AC Silent Study Hall',
                  prefixIcon: Icons.notes_rounded,
                  enabled: !isSubmitting,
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
            label: 'Create',
            isLoading: isSubmitting,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }
}

class AddSectionDialog extends ConsumerStatefulWidget {
  final UuidValue floorId;

  const AddSectionDialog({super.key, required this.floorId});

  @override
  ConsumerState<AddSectionDialog> createState() => _AddSectionDialogState();
}

class _AddSectionDialogState extends ConsumerState<AddSectionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Zone A');
  final _typeController = TextEditingController(text: 'AC Silent');
  final _rowsController = TextEditingController(text: '4');
  final _colsController = TextEditingController(text: '5');

  @override
  void dispose() {
    _nameController.dispose();
    _typeController.dispose();
    _rowsController.dispose();
    _colsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final created = await ref
        .read(seatLayoutNotifierProvider.notifier)
        .createSection(
          CreateSectionRequest(
            floorId: widget.floorId,
            name: _nameController.text.trim(),
            sectionType: _typeController.text.trim(),
            gridRows: int.parse(_rowsController.text.trim()),
            gridColumns: int.parse(_colsController.text.trim()),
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
      title: const Text('Add Section / Zone'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppTextField(
                  controller: _nameController,
                  label: 'Section Name',
                  hint: 'Zone A',
                  prefixIcon: Icons.grid_view_rounded,
                  validator: (v) =>
                      FormValidators.requiredField(v, 'Section name'),
                  enabled: !isSubmitting,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _typeController,
                  label: 'Section Type',
                  hint: 'AC Silent / Cubicles / General',
                  prefixIcon: Icons.category_outlined,
                  validator: (v) =>
                      FormValidators.requiredField(v, 'Section type'),
                  enabled: !isSubmitting,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: _rowsController,
                        label: 'Grid Rows',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1 || n > 50) return '1–50';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppTextField(
                        controller: _colsController,
                        label: 'Grid Cols',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = int.tryParse(v?.trim() ?? '');
                          if (n == null || n < 1 || n > 50) return '1–50';
                          return null;
                        },
                        enabled: !isSubmitting,
                      ),
                    ),
                  ],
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
            label: 'Create',
            isLoading: isSubmitting,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }
}
