import 'package:equatable/equatable.dart';
import 'package:library_manager_client/library_manager_client.dart';

/// Immutable Riverpod UI state for interactive floor & seat management.
class SeatLayoutState extends Equatable {
  final bool isLoading;
  final bool isSubmitting;
  final FloorLayoutResponse? layout;
  final UuidValue? selectedFloorId;
  final UuidValue? selectedSectionId;
  final SeatStatus? statusFilter;
  final ShiftTiming? shiftFilter;
  final SeatType? seatTypeFilter;
  final String searchQuery;
  final String? errorMessage;

  const SeatLayoutState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.layout,
    this.selectedFloorId,
    this.selectedSectionId,
    this.statusFilter,
    this.shiftFilter,
    this.seatTypeFilter,
    this.searchQuery = '',
    this.errorMessage,
  });

  SeatLayoutState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    FloorLayoutResponse? layout,
    UuidValue? selectedFloorId,
    bool clearSelectedFloor = false,
    UuidValue? selectedSectionId,
    bool clearSelectedSection = false,
    SeatStatus? statusFilter,
    bool clearStatusFilter = false,
    ShiftTiming? shiftFilter,
    bool clearShiftFilter = false,
    SeatType? seatTypeFilter,
    bool clearSeatTypeFilter = false,
    String? searchQuery,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SeatLayoutState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      layout: layout ?? this.layout,
      selectedFloorId: clearSelectedFloor
          ? null
          : (selectedFloorId ?? this.selectedFloorId),
      selectedSectionId: clearSelectedSection
          ? null
          : (selectedSectionId ?? this.selectedSectionId),
      statusFilter: clearStatusFilter
          ? null
          : (statusFilter ?? this.statusFilter),
      shiftFilter: clearShiftFilter ? null : (shiftFilter ?? this.shiftFilter),
      seatTypeFilter: clearSeatTypeFilter
          ? null
          : (seatTypeFilter ?? this.seatTypeFilter),
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    isSubmitting,
    layout,
    selectedFloorId,
    selectedSectionId,
    statusFilter,
    shiftFilter,
    seatTypeFilter,
    searchQuery,
    errorMessage,
  ];
}
