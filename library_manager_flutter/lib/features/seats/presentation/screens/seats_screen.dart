import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../shared/widgets/feedback_banner.dart';
import '../../domain/seat_layout_state.dart';
import '../providers/seat_provider.dart';
import '../widgets/add_floor_section_dialogs.dart';
import '../widgets/add_seat_dialogs.dart';
import '../widgets/seat_detail_sheet.dart';
import '../widgets/seat_tile.dart';
import '../widgets/seat_ui_helpers.dart';

/// Interactive Visual Floor Layout & Seat Management screen.
class SeatsScreen extends ConsumerStatefulWidget {
  const SeatsScreen({super.key});

  @override
  ConsumerState<SeatsScreen> createState() => _SeatsScreenState();
}

class _SeatsScreenState extends ConsumerState<SeatsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Floor? _activeFloor(FloorLayoutResponse layout, UuidValue? selectedFloorId) {
    if (layout.floors.isEmpty) return null;
    if (selectedFloorId != null) {
      for (final f in layout.floors) {
        if (f.id == selectedFloorId) return f;
      }
    }
    return layout.floors.first;
  }

  Future<void> _openAddFloor(FloorLayoutResponse? layout) async {
    final nextNum = layout == null || layout.floors.isEmpty
        ? 0
        : layout.floors
                  .map((f) => f.floorNumber)
                  .reduce((a, b) => a > b ? a : b) +
              1;
    final created = await showDialog<Floor>(
      context: context,
      builder: (_) => AddFloorDialog(nextFloorNumber: nextNum),
    );
    if (created != null && mounted) {
      context.showFeedbackSnackBar(
        'Created ${created.name}.',
        type: FeedbackType.success,
      );
    }
  }

  Future<void> _openAddSection(Floor floor) async {
    final created = await showDialog<Section>(
      context: context,
      builder: (_) => AddSectionDialog(floorId: floor.id),
    );
    if (created != null && mounted) {
      context.showFeedbackSnackBar(
        'Created section ${created.name}.',
        type: FeedbackType.success,
      );
    }
  }

  Future<void> _openAddSingleSeat(Section section) async {
    final created = await showDialog<SeatDetailResponse>(
      context: context,
      builder: (_) => AddSingleSeatDialog(section: section),
    );
    if (created != null && mounted) {
      context.showFeedbackSnackBar(
        'Added seat ${created.seat.seatNumber}.',
        type: FeedbackType.success,
      );
    }
  }

  Future<void> _openBulkCreateSeats(Section section) async {
    final created = await showDialog<List<Seat>>(
      context: context,
      builder: (_) => BulkCreateSeatsDialog(section: section),
    );
    if (created != null && mounted) {
      context.showFeedbackSnackBar(
        'Generated ${created.length} seats in ${section.name}.',
        type: FeedbackType.success,
      );
    }
  }

  void _openSeatDetails(SeatDetailResponse detail) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SeatDetailSheet(detail: detail),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(seatLayoutNotifierProvider);
    final notifier = ref.read(seatLayoutNotifierProvider.notifier);
    final layout = state.layout;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (state.isLoading && layout == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (layout == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (state.errorMessage != null) ...[
                  FeedbackBanner(
                    message: state.errorMessage!,
                    type: FeedbackType.error,
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton.icon(
                  onPressed: () => notifier.loadLayout(),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry Loading Floor Layout'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final activeFloor = _activeFloor(layout, state.selectedFloorId);
    final activeSection = layout.sections.isEmpty
        ? null
        : state.selectedSectionId != null
        ? layout.sections
              .where((s) => s.id == state.selectedSectionId)
              .firstOrNull
        : layout.sections.first;

    return RefreshIndicator(
      onRefresh: () => notifier.loadLayout(showSpinner: false),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (state.errorMessage != null) ...[
            FeedbackBanner(
              message: state.errorMessage!,
              type: FeedbackType.error,
              onDismiss: notifier.clearError,
            ),
            const SizedBox(height: 14),
          ],
          _buildKpiLegendBar(context, layout, state, notifier),
          const SizedBox(height: 16),
          _buildToolbar(
            context,
            layout: layout,
            activeFloor: activeFloor,
            activeSection: activeSection,
            state: state,
            notifier: notifier,
          ),
          const SizedBox(height: 18),
          if (layout.floors.isEmpty)
            _EmptyFloorSetupCard(
              icon: Icons.layers_outlined,
              title: 'Configure Your First Floor',
              subtitle:
                  'Create a floor (e.g. Ground Floor), add reading zones/sections, and generate your visual seat map.',
              actionLabel: 'Add First Floor',
              onAction: () => _openAddFloor(layout),
            )
          else if (layout.sections.isEmpty && activeFloor != null)
            _EmptyFloorSetupCard(
              icon: Icons.grid_view_rounded,
              title: 'No Sections on ${activeFloor.name}',
              subtitle:
                  'Add a reading zone or cubicle section before generating seats.',
              actionLabel: 'Add Section',
              onAction: () => _openAddSection(activeFloor),
            )
          else if (layout.seats.isEmpty)
            _EmptyFloorSetupCard(
              icon: Icons.event_seat_outlined,
              title: 'No Matching Seats Found',
              subtitle:
                  state.statusFilter != null ||
                      state.shiftFilter != null ||
                      state.searchQuery.isNotEmpty
                  ? 'Clear active filters to view all seats, or generate seats in a section.'
                  : 'Generate a seat grid in ${activeSection?.name ?? "your section"} in seconds.',
              actionLabel: activeSection != null
                  ? 'Bulk Generate Grid'
                  : 'Refresh Layout',
              onAction: activeSection != null
                  ? () => _openBulkCreateSeats(activeSection)
                  : () => notifier.loadLayout(),
            )
          else
            ..._buildSectionGrids(context, layout, colors),
        ],
      ),
    );
  }

  Widget _buildKpiLegendBar(
    BuildContext context,
    FloorLayoutResponse layout,
    SeatLayoutState state,
    SeatLayoutNotifier notifier,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _KpiStatChip(
            label: 'All Seats',
            count: layout.totalCount,
            selected: state.statusFilter == null,
            color: Theme.of(context).colorScheme.primary,
            onTap: () => notifier.setStatusFilter(null),
          ),
          const SizedBox(width: 8),
          _KpiStatChip(
            label: 'Vacant',
            count: layout.vacantCount,
            selected: state.statusFilter == SeatStatus.vacant,
            color: const Color(0xFF00897B),
            onTap: () => notifier.setStatusFilter(SeatStatus.vacant),
          ),
          const SizedBox(width: 8),
          _KpiStatChip(
            label: 'Occupied',
            count: layout.occupiedCount,
            selected: state.statusFilter == SeatStatus.occupied,
            color: const Color(0xFF3949AB),
            onTap: () => notifier.setStatusFilter(SeatStatus.occupied),
          ),
          const SizedBox(width: 8),
          _KpiStatChip(
            label: 'Reserved',
            count: layout.reservedCount,
            selected: state.statusFilter == SeatStatus.reserved,
            color: const Color(0xFFE69500),
            onTap: () => notifier.setStatusFilter(SeatStatus.reserved),
          ),
          const SizedBox(width: 8),
          _KpiStatChip(
            label: 'Unavailable',
            count: layout.maintenanceCount,
            selected: state.statusFilter == SeatStatus.maintenance,
            color: Theme.of(context).colorScheme.outline,
            onTap: () => notifier.setStatusFilter(SeatStatus.maintenance),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(
    BuildContext context, {
    required FloorLayoutResponse layout,
    required Floor? activeFloor,
    required Section? activeSection,
    required SeatLayoutState state,
    required SeatLayoutNotifier notifier,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilterChip(
                  label: const Text('All Floors'),
                  selected: state.selectedFloorId == null,
                  onSelected: (_) => notifier.selectFloor(null),
                ),
                ...layout.floors.map(
                  (floor) => FilterChip(
                    label: Text(floor.name),
                    selected: state.selectedFloorId == floor.id,
                    onSelected: (_) => notifier.selectFloor(floor.id),
                  ),
                ),
                ActionChip(
                  avatar: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add Floor'),
                  onPressed: () => _openAddFloor(layout),
                ),
                if (activeFloor != null)
                  ActionChip(
                    avatar: const Icon(Icons.grid_view_rounded, size: 18),
                    label: const Text('Add Section'),
                    onPressed: () => _openAddSection(activeFloor),
                  ),
                if (activeSection != null) ...[
                  ActionChip(
                    avatar: const Icon(Icons.add_box_outlined, size: 18),
                    label: const Text('Add Seat'),
                    onPressed: () => _openAddSingleSeat(activeSection),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.view_module_outlined, size: 18),
                    label: const Text('Bulk Grid'),
                    onPressed: () => _openBulkCreateSeats(activeSection),
                  ),
                ],
              ],
            ),
            if (layout.sections.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Sections:',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  FilterChip(
                    label: const Text('All'),
                    selected: state.selectedSectionId == null,
                    onSelected: (_) => notifier.selectSection(null),
                  ),
                  ...layout.sections.map(
                    (section) => FilterChip(
                      label: Text(section.name),
                      selected: state.selectedSectionId == section.id,
                      onSelected: (_) => notifier.selectSection(section.id),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 560;
                final searchField = TextField(
                  controller: _searchController,
                  onChanged: notifier.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search seat # or student name...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              notifier.setSearchQuery('');
                            },
                            icon: const Icon(Icons.clear_rounded),
                          )
                        : null,
                    isDense: true,
                  ),
                );
                final shiftDropdown = DropdownButtonFormField<ShiftTiming?>(
                  initialValue: state.shiftFilter,
                  isDense: true,
                  decoration: const InputDecoration(
                    labelText: 'Shift Filter',
                    isDense: true,
                  ),
                  items: [
                    const DropdownMenuItem<ShiftTiming?>(
                      value: null,
                      child: Text('All Shifts'),
                    ),
                    ...ShiftTiming.values.map(
                      (shift) => DropdownMenuItem<ShiftTiming?>(
                        value: shift,
                        child: Text(SeatUiHelpers.shiftLabel(shift)),
                      ),
                    ),
                  ],
                  onChanged: (v) => notifier.setShiftFilter(v),
                );

                if (wide) {
                  return Row(
                    children: [
                      Expanded(flex: 3, child: searchField),
                      const SizedBox(width: 12),
                      Expanded(flex: 2, child: shiftDropdown),
                    ],
                  );
                }
                return Column(
                  children: [
                    searchField,
                    const SizedBox(height: 10),
                    shiftDropdown,
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSectionGrids(
    BuildContext context,
    FloorLayoutResponse layout,
    ColorScheme colors,
  ) {
    final seatsBySection = <UuidValue, List<SeatDetailResponse>>{};
    for (final detail in layout.seats) {
      seatsBySection.putIfAbsent(detail.section.id, () => []).add(detail);
    }

    return layout.sections
        .where((sec) => (seatsBySection[sec.id] ?? []).isNotEmpty)
        .map((section) {
          final sectionSeats = seatsBySection[section.id]!;
          final floorName = sectionSeats.first.floor.name;

          // Group seats by physical rowIndex to preserve spatial layout.
          final rowsMap = <int, List<SeatDetailResponse>>{};
          for (final d in sectionSeats) {
            rowsMap.putIfAbsent(d.seat.rowIndex, () => []).add(d);
          }
          final sortedRowKeys = rowsMap.keys.toList()..sort();

          return Card(
            margin: const EdgeInsets.only(bottom: 18),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$floorName • ${section.name}',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                            Text(
                              '${section.sectionType} • ${sectionSeats.length} seats shown',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Add seat to ${section.name}',
                        onPressed: () => _openAddSingleSeat(section),
                        icon: const Icon(Icons.add_circle_outline_rounded),
                      ),
                    ],
                  ),
                  const Divider(height: 22),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: sortedRowKeys.map((rowKey) {
                        final rowSeats = rowsMap[rowKey]!
                          ..sort(
                            (a, b) =>
                                a.seat.colIndex.compareTo(b.seat.colIndex),
                          );
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 34,
                                child: Text(
                                  'R${rowKey + 1}',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: colors.onSurfaceVariant,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                              ...rowSeats.map(
                                (detail) => Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: SeatTile(
                                    detail: detail,
                                    onTap: () => _openSeatDetails(detail),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          );
        })
        .toList();
  }
}

class _KpiStatChip extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _KpiStatChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onTap(),
      avatar: CircleAvatar(
        backgroundColor: color,
        radius: 6,
      ),
      label: Text('$label ($count)'),
    );
  }
}

class _EmptyFloorSetupCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  const _EmptyFloorSetupCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 36, color: colors.onPrimaryContainer),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.add_rounded),
                  label: Text(actionLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
