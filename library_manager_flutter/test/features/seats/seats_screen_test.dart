import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager_client/library_manager_client.dart';
import 'package:library_manager_flutter/core/theme/app_theme.dart';
import 'package:library_manager_flutter/features/seats/data/seat_repository.dart';
import 'package:library_manager_flutter/features/seats/presentation/screens/seats_screen.dart';

class _FakeSeatRemoteRepository implements SeatRemoteRepository {
  @override
  Future<FloorLayoutResponse> getFloorLayout({
    SeatFilterRequest? filter,
  }) async {
    final now = DateTime.now().toUtc();
    final libId = UuidValue.fromString('11111111-1111-1111-1111-111111111111');
    final floorId = UuidValue.fromString(
      '22222222-2222-2222-2222-222222222222',
    );
    final sectionId = UuidValue.fromString(
      '33333333-3333-3333-3333-333333333333',
    );
    final seat1Id = UuidValue.fromString(
      '44444444-4444-4444-4444-444444444441',
    );
    final seat2Id = UuidValue.fromString(
      '44444444-4444-4444-4444-444444444442',
    );

    final floor = Floor(
      id: floorId,
      libraryId: libId,
      name: 'Ground Floor',
      floorNumber: 0,
      createdAt: now,
      updatedAt: now,
    );
    final section = Section(
      id: sectionId,
      floorId: floorId,
      name: 'Zone A',
      sectionType: 'AC Silent',
      gridRows: 1,
      gridColumns: 2,
      createdAt: now,
      updatedAt: now,
    );

    final seat1 = Seat(
      id: seat1Id,
      sectionId: sectionId,
      seatNumber: 'A-01',
      rowIndex: 0,
      colIndex: 0,
      seatType: SeatType.standard,
      status: SeatStatus.vacant,
      createdAt: now,
      updatedAt: now,
    );
    final seat2 = Seat(
      id: seat2Id,
      sectionId: sectionId,
      seatNumber: 'A-02',
      rowIndex: 0,
      colIndex: 1,
      seatType: SeatType.privateCubicle,
      status: SeatStatus.occupied,
      hasLocker: true,
      createdAt: now,
      updatedAt: now,
    );

    final assignment = SeatAssignment(
      seatId: seat2Id,
      studentMembershipId: UuidValue.fromString(
        '55555555-5555-5555-5555-555555555555',
      ),
      assignedFrom: now,
      shiftTiming: ShiftTiming.morning,
      status: SeatAssignmentStatus.active,
      createdAt: now,
      updatedAt: now,
    );

    return FloorLayoutResponse(
      floors: [floor],
      sections: [section],
      seats: [
        SeatDetailResponse(
          seat: seat1,
          floor: floor,
          section: section,
          activeAssignments: const [],
        ),
        SeatDetailResponse(
          seat: seat2,
          floor: floor,
          section: section,
          activeAssignments: [
            SeatAssignmentInfo(
              assignment: assignment,
              studentName: 'Aarav Patel',
              studentEmail: 'aarav@student.com',
              studentPhone: '9876543210',
            ),
          ],
        ),
      ],
      totalCount: 2,
      vacantCount: 1,
      occupiedCount: 1,
      reservedCount: 0,
      maintenanceCount: 0,
    );
  }

  @override
  Future<List<AssignableMembershipInfo>> listAssignableMemberships() async =>
      const [];

  @override
  Future<SeatDetailResponse> assignSeat(AssignSeatRequest request) =>
      throw UnimplementedError();

  @override
  Future<List<Seat>> bulkCreateSeats(BulkCreateSeatsRequest request) =>
      throw UnimplementedError();

  @override
  Future<Floor> createFloor(CreateFloorRequest request) =>
      throw UnimplementedError();

  @override
  Future<SeatDetailResponse> createSeat(CreateSeatRequest request) =>
      throw UnimplementedError();

  @override
  Future<Section> createSection(CreateSectionRequest request) =>
      throw UnimplementedError();

  @override
  Future<ApiResponse> deleteSeat(UuidValue seatId) =>
      throw UnimplementedError();

  @override
  Future<SeatDetailResponse> releaseSeat(ReleaseSeatRequest request) =>
      throw UnimplementedError();

  @override
  Future<SeatDetailResponse> updateSeat(UpdateSeatRequest request) =>
      throw UnimplementedError();
}

void main() {
  testWidgets(
    'SeatsScreen renders interactive floor layout KPIs and opens detail sheet',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            seatRepositoryProvider.overrideWithValue(
              _FakeSeatRemoteRepository(),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const Scaffold(body: SeatsScreen()),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('All Seats (2)'), findsOneWidget);
      expect(find.text('Vacant (1)'), findsOneWidget);
      expect(find.text('Occupied (1)'), findsOneWidget);
      expect(find.text('A-01'), findsOneWidget);
      expect(find.text('A-02'), findsOneWidget);
      expect(find.text('Aarav Patel'), findsOneWidget);

      await tester.tap(find.text('A-02'));
      await tester.pumpAndSettle();

      expect(find.text('Seat A-02'), findsOneWidget);
      expect(find.text('Active Shift Assignments'), findsOneWidget);
      expect(find.text('Release'), findsOneWidget);
    },
  );
}
