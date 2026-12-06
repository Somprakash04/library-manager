import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/errors/app_failure.dart';
import '../../data/seat_repository.dart';
import '../../domain/seat_layout_state.dart';

final seatLayoutNotifierProvider =
    NotifierProvider<SeatLayoutNotifier, SeatLayoutState>(
      SeatLayoutNotifier.new,
    );

/// Manages live floor layout data, filters, and seat mutations.
class SeatLayoutNotifier extends Notifier<SeatLayoutState> {
  SeatRemoteRepository get _repository => ref.read(seatRepositoryProvider);

  @override
  SeatLayoutState build() {
    Future.microtask(() => loadLayout());
    return const SeatLayoutState(isLoading: true);
  }

  Future<void> loadLayout({bool showSpinner = true}) async {
    if (showSpinner) {
      state = state.copyWith(isLoading: true, clearError: true);
    }

    try {
      final filter = SeatFilterRequest(
        floorId: state.selectedFloorId,
        sectionId: state.selectedSectionId,
        status: state.statusFilter,
        shiftTiming: state.shiftFilter,
        seatType: state.seatTypeFilter,
        searchQuery: state.searchQuery.trim().isEmpty
            ? null
            : state.searchQuery.trim(),
      );

      final layout = await _repository.getFloorLayout(filter: filter);
      state = state.copyWith(
        isLoading: false,
        layout: layout,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: AppFailure.fromError(e).message,
      );
    }
  }

  Future<void> selectFloor(UuidValue? floorId) async {
    state = state.copyWith(
      selectedFloorId: floorId,
      clearSelectedFloor: floorId == null,
      clearSelectedSection: true,
    );
    await loadLayout();
  }

  Future<void> selectSection(UuidValue? sectionId) async {
    state = state.copyWith(
      selectedSectionId: sectionId,
      clearSelectedSection: sectionId == null,
    );
    await loadLayout();
  }

  Future<void> setStatusFilter(SeatStatus? status) async {
    final next = state.statusFilter == status ? null : status;
    state = state.copyWith(
      statusFilter: next,
      clearStatusFilter: next == null,
    );
    await loadLayout();
  }

  Future<void> setShiftFilter(ShiftTiming? shift) async {
    state = state.copyWith(
      shiftFilter: shift,
      clearShiftFilter: shift == null,
    );
    await loadLayout();
  }

  Future<void> setSearchQuery(String query) async {
    state = state.copyWith(searchQuery: query);
    await loadLayout(showSpinner: false);
  }

  Future<Floor?> createFloor(CreateFloorRequest request) async {
    return _runMutation(() async {
      final floor = await _repository.createFloor(request);
      state = state.copyWith(
        selectedFloorId: floor.id,
        clearSelectedSection: true,
      );
      await loadLayout(showSpinner: false);
      return floor;
    });
  }

  Future<Section?> createSection(CreateSectionRequest request) async {
    return _runMutation(() async {
      final section = await _repository.createSection(request);
      state = state.copyWith(selectedSectionId: section.id);
      await loadLayout(showSpinner: false);
      return section;
    });
  }

  Future<SeatDetailResponse?> createSeat(CreateSeatRequest request) async {
    return _runMutation(() async {
      final created = await _repository.createSeat(request);
      await loadLayout(showSpinner: false);
      return created;
    });
  }

  Future<List<Seat>?> bulkCreateSeats(BulkCreateSeatsRequest request) async {
    return _runMutation(() async {
      final created = await _repository.bulkCreateSeats(request);
      await loadLayout(showSpinner: false);
      return created;
    });
  }

  Future<SeatDetailResponse?> updateSeat(UpdateSeatRequest request) async {
    return _runMutation(() async {
      final updated = await _repository.updateSeat(request);
      await loadLayout(showSpinner: false);
      return updated;
    });
  }

  Future<bool> deleteSeat(UuidValue seatId) async {
    final res = await _runMutation(() async {
      await _repository.deleteSeat(seatId);
      await loadLayout(showSpinner: false);
      return true;
    });
    return res ?? false;
  }

  Future<SeatDetailResponse?> assignSeat(AssignSeatRequest request) async {
    return _runMutation(() async {
      final updated = await _repository.assignSeat(request);
      await loadLayout(showSpinner: false);
      return updated;
    });
  }

  Future<SeatDetailResponse?> releaseSeat(ReleaseSeatRequest request) async {
    return _runMutation(() async {
      final updated = await _repository.releaseSeat(request);
      await loadLayout(showSpinner: false);
      return updated;
    });
  }

  Future<List<AssignableMembershipInfo>> fetchAssignableMemberships() {
    return _repository.listAssignableMemberships();
  }

  Future<T?> _runMutation<T>(Future<T> Function() action) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final result = await action();
      state = state.copyWith(isSubmitting: false);
      return result;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: AppFailure.fromError(e).message,
      );
      return null;
    }
  }

  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(clearError: true);
    }
  }
}
