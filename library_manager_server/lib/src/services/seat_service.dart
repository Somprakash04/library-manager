import 'package:serverpod/serverpod.dart';

import '../exceptions/app_exceptions.dart';
import '../generated/protocol.dart';
import '../middleware/auth_guard.dart';
import '../repositories/manager_repository.dart';
import '../repositories/seat_repository.dart';
import '../validators/seat_validator.dart';

/// Business service managing library floors, sections, seat layouts,
/// and shift-aware seat allocations.
class SeatService {
  final SeatDataRepository _seatRepository;
  final ManagerRepository _managerRepository;

  SeatService({
    SeatDataRepository? seatRepository,
    ManagerRepository? managerRepository,
  }) : _seatRepository = seatRepository ?? SeatDataRepository(),
       _managerRepository = managerRepository ?? ManagerRepository();

  // --------------------------------------------------------------------------
  // Floors & Sections
  // --------------------------------------------------------------------------

  Future<Floor> createFloor(
    Session session,
    CreateFloorRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    SeatValidator.validateCreateFloor(request);

    final existing = await _seatRepository.findFloorByNumber(
      session,
      manager.libraryId,
      request.floorNumber,
    );
    if (existing != null) {
      throw ConflictException(
        'Floor number ${request.floorNumber} already exists in this library.',
      );
    }

    final now = DateTime.now().toUtc();
    return await session.db.transaction((transaction) async {
      final floor = await _seatRepository.insertFloor(
        session,
        Floor(
          libraryId: manager.libraryId,
          name: request.name.trim(),
          floorNumber: request.floorNumber,
          description: request.description?.trim(),
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'FLOOR_CREATED',
          entityName: 'floors',
          entityId: floor.id,
          newValuesJson:
              '{"name":"${floor.name}","floorNumber":${floor.floorNumber}}',
          createdAt: now,
        ),
        transaction: transaction,
      );

      return floor;
    });
  }

  Future<List<Floor>> listFloors(Session session) async {
    final manager = await AuthGuard.requireManager(session);
    return await _seatRepository.listFloorsByLibrary(
      session,
      manager.libraryId,
    );
  }

  Future<Section> createSection(
    Session session,
    CreateSectionRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    SeatValidator.validateCreateSection(request);

    final floor = await _seatRepository.findFloorById(session, request.floorId);
    if (floor == null || !floor.isActive) {
      throw NotFoundException('Floor not found.');
    }
    if (floor.libraryId != manager.libraryId) {
      throw ForbiddenException('You cannot modify floors of another library.');
    }

    final now = DateTime.now().toUtc();
    return await session.db.transaction((transaction) async {
      final section = await _seatRepository.insertSection(
        session,
        Section(
          floorId: floor.id,
          name: request.name.trim(),
          sectionType: request.sectionType.trim(),
          gridRows: request.gridRows,
          gridColumns: request.gridColumns,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SECTION_CREATED',
          entityName: 'sections',
          entityId: section.id,
          newValuesJson:
              '{"name":"${section.name}","rows":${section.gridRows},"columns":${section.gridColumns}}',
          createdAt: now,
        ),
        transaction: transaction,
      );

      return section;
    });
  }

  Future<List<Section>> listSections(
    Session session, {
    UuidValue? floorId,
  }) async {
    final manager = await AuthGuard.requireManager(session);
    final floors = await _seatRepository.listFloorsByLibrary(
      session,
      manager.libraryId,
    );
    final allowedFloorIds = floors.map((f) => f.id).toSet();

    if (floorId != null) {
      if (!allowedFloorIds.contains(floorId)) {
        throw NotFoundException('Floor not found in your library.');
      }
      return await _seatRepository.listSectionsByFloorIds(session, {floorId});
    }

    return await _seatRepository.listSectionsByFloorIds(
      session,
      allowedFloorIds,
    );
  }

  // --------------------------------------------------------------------------
  // Seat CRUD & Bulk Creation
  // --------------------------------------------------------------------------

  Future<SeatDetailResponse> createSeat(
    Session session,
    CreateSeatRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    SeatValidator.validateCreateSeat(request);

    final section = await _requireSectionInLibrary(
      session,
      request.sectionId,
      manager.libraryId,
    );

    final normalizedSeatNumber = request.seatNumber.trim();
    final existing = await _seatRepository.findSeatByNumber(
      session,
      section.id,
      normalizedSeatNumber,
    );
    if (existing != null) {
      throw ConflictException(
        'Seat "$normalizedSeatNumber" already exists in section "${section.name}".',
      );
    }

    final now = DateTime.now().toUtc();
    final inserted = await session.db.transaction((transaction) async {
      final seat = await _seatRepository.insertSeat(
        session,
        Seat(
          sectionId: section.id,
          seatNumber: normalizedSeatNumber,
          rowIndex: request.rowIndex,
          colIndex: request.colIndex,
          seatType: request.seatType,
          status: SeatStatus.vacant,
          hasPowerSocket: request.hasPowerSocket,
          hasLocker: request.hasLocker,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      if (request.rowIndex + 1 > section.gridRows ||
          request.colIndex + 1 > section.gridColumns) {
        await _seatRepository.updateSection(
          session,
          section.copyWith(
            gridRows: request.rowIndex + 1 > section.gridRows
                ? request.rowIndex + 1
                : section.gridRows,
            gridColumns: request.colIndex + 1 > section.gridColumns
                ? request.colIndex + 1
                : section.gridColumns,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEAT_CREATED',
          entityName: 'seats',
          entityId: seat.id,
          newValuesJson:
              '{"seatNumber":"${seat.seatNumber}","type":"${seat.seatType.name}"}',
          createdAt: now,
        ),
        transaction: transaction,
      );

      return seat;
    });

    return await getSeatDetail(session, inserted.id);
  }

  Future<List<Seat>> bulkCreateSeats(
    Session session,
    BulkCreateSeatsRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    SeatValidator.validateBulkCreateSeats(request);

    final section = await _requireSectionInLibrary(
      session,
      request.sectionId,
      manager.libraryId,
    );

    final existingSeats = await _seatRepository.listSeatsBySectionIds(
      session,
      {section.id},
    );
    final existingNumbers = existingSeats
        .map((s) => s.seatNumber.toUpperCase())
        .toSet();

    final prefix = request.prefix.trim().toUpperCase();
    final now = DateTime.now().toUtc();
    final seatsToInsert = <Seat>[];

    var counter = request.startNumber;
    for (var r = 0; r < request.rows; r++) {
      for (var c = 0; c < request.columns; c++) {
        final label = '$prefix-${counter.toString().padLeft(2, '0')}';
        if (existingNumbers.contains(label.toUpperCase())) {
          throw ConflictException(
            'Cannot bulk-create seats: "$label" already exists in "${section.name}".',
          );
        }
        seatsToInsert.add(
          Seat(
            sectionId: section.id,
            seatNumber: label,
            rowIndex: r,
            colIndex: c,
            seatType: request.seatType,
            status: SeatStatus.vacant,
            hasPowerSocket: request.hasPowerSocket,
            hasLocker: request.hasLocker,
            isActive: true,
            createdAt: now,
            updatedAt: now,
          ),
        );
        counter++;
      }
    }

    return await session.db.transaction((transaction) async {
      final inserted = await _seatRepository.insertSeats(
        session,
        seatsToInsert,
        transaction: transaction,
      );

      if (request.rows > section.gridRows ||
          request.columns > section.gridColumns) {
        await _seatRepository.updateSection(
          session,
          section.copyWith(
            gridRows: request.rows > section.gridRows
                ? request.rows
                : section.gridRows,
            gridColumns: request.columns > section.gridColumns
                ? request.columns
                : section.gridColumns,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEATS_BULK_CREATED',
          entityName: 'sections',
          entityId: section.id,
          newValuesJson:
              '{"count":${inserted.length},"prefix":"$prefix","rows":${request.rows},"columns":${request.columns}}',
          createdAt: now,
        ),
        transaction: transaction,
      );

      return inserted;
    });
  }

  Future<SeatDetailResponse> getSeatDetail(
    Session session,
    UuidValue seatId,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    final seat = await _requireSeatInLibrary(
      session,
      seatId,
      manager.libraryId,
    );
    final section = seat.section!;
    final floor = section.floor!;

    final assignments = await _seatRepository.listActiveAssignmentsBySeatIds(
      session,
      {seat.id},
    );

    return SeatDetailResponse(
      seat: seat,
      floor: floor,
      section: section,
      activeAssignments: _mapAssignmentInfos(assignments),
    );
  }

  Future<FloorLayoutResponse> getFloorLayout(
    Session session, {
    SeatFilterRequest? filter,
  }) async {
    final manager = await AuthGuard.requireManager(session);
    final floors = await _seatRepository.listFloorsByLibrary(
      session,
      manager.libraryId,
    );
    final floorById = {for (final f in floors) f.id: f};

    final allSections = await _seatRepository.listSectionsByFloorIds(
      session,
      floorById.keys.toSet(),
    );
    final sectionById = {for (final s in allSections) s.id: s};

    // Determine sections in scope from optional floorId / sectionId filters.
    var scopedSections = allSections;
    if (filter?.floorId != null) {
      if (!floorById.containsKey(filter!.floorId)) {
        throw NotFoundException('Floor not found in your library.');
      }
      scopedSections = scopedSections
          .where((s) => s.floorId == filter.floorId)
          .toList();
    }
    if (filter?.sectionId != null) {
      if (!sectionById.containsKey(filter!.sectionId)) {
        throw NotFoundException('Section not found in your library.');
      }
      scopedSections = scopedSections
          .where((s) => s.id == filter.sectionId)
          .toList();
    }

    final scopeSeats = await _seatRepository.listSeatsBySectionIds(
      session,
      scopedSections.map((s) => s.id).toSet(),
    );

    final activeAssignments = await _seatRepository
        .listActiveAssignmentsBySeatIds(
          session,
          scopeSeats.map((s) => s.id).toSet(),
        );

    final assignmentsBySeatId = <UuidValue, List<SeatAssignment>>{};
    for (final a in activeAssignments) {
      assignmentsBySeatId.putIfAbsent(a.seatId, () => []).add(a);
    }

    // Compute live KPI counts across the active floor/section scope.
    var vacantCount = 0;
    var occupiedCount = 0;
    var reservedCount = 0;
    var maintenanceCount = 0;
    for (final s in scopeSeats) {
      switch (s.status) {
        case SeatStatus.vacant:
          vacantCount++;
        case SeatStatus.occupied:
          occupiedCount++;
        case SeatStatus.reserved:
          reservedCount++;
        case SeatStatus.maintenance:
          maintenanceCount++;
      }
    }

    final query = filter?.searchQuery?.trim().toLowerCase() ?? '';
    final filteredDetails = <SeatDetailResponse>[];
    for (final seat in scopeSeats) {
      if (filter?.status != null && seat.status != filter!.status) continue;
      if (filter?.seatType != null && seat.seatType != filter!.seatType) {
        continue;
      }

      final seatAssignments = assignmentsBySeatId[seat.id] ?? const [];
      if (filter?.shiftTiming != null) {
        final hasConflict = SeatValidator.hasShiftConflict(
          requestedShift: filter!.shiftTiming!,
          activeShifts: seatAssignments.map((a) => a.shiftTiming),
        );
        // When filtering by shift & status == vacant, exclude seats busy in that shift.
        if (filter.status == SeatStatus.vacant && hasConflict) continue;
        // When filtering by shift & status == occupied, keep seats occupied in that shift.
        if (filter.status == SeatStatus.occupied && !hasConflict) continue;
      }

      final assignmentInfos = _mapAssignmentInfos(seatAssignments);
      if (query.isNotEmpty) {
        final matchesSeat = seat.seatNumber.toLowerCase().contains(query);
        final matchesStudent = assignmentInfos.any(
          (info) =>
              info.studentName.toLowerCase().contains(query) ||
              info.studentPhone.toLowerCase().contains(query),
        );
        if (!matchesSeat && !matchesStudent) continue;
      }

      final section = sectionById[seat.sectionId]!;
      final floor = floorById[section.floorId]!;
      filteredDetails.add(
        SeatDetailResponse(
          seat: seat,
          floor: floor,
          section: section,
          activeAssignments: assignmentInfos,
        ),
      );
    }

    return FloorLayoutResponse(
      floors: floors,
      sections: scopedSections,
      seats: filteredDetails,
      totalCount: scopeSeats.length,
      vacantCount: vacantCount,
      occupiedCount: occupiedCount,
      reservedCount: reservedCount,
      maintenanceCount: maintenanceCount,
    );
  }

  Future<SeatDetailResponse> updateSeat(
    Session session,
    UpdateSeatRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    SeatValidator.validateUpdateSeat(request);

    final seat = await _requireSeatInLibrary(
      session,
      request.seatId,
      manager.libraryId,
    );

    if (request.seatNumber != null &&
        request.seatNumber!.trim() != seat.seatNumber) {
      final duplicate = await _seatRepository.findSeatByNumber(
        session,
        seat.sectionId,
        request.seatNumber!.trim(),
      );
      if (duplicate != null && duplicate.id != seat.id) {
        throw ConflictException(
          'Seat "${request.seatNumber!.trim()}" already exists in this section.',
        );
      }
    }

    final now = DateTime.now().toUtc();
    if (request.status == SeatStatus.maintenance) {
      final activeAssignments = await _seatRepository
          .listActiveAssignmentsBySeatIds(
            session,
            {seat.id},
          );
      if (activeAssignments.isNotEmpty) {
        throw ConflictException(
          'Release active student assignments before placing seat "${seat.seatNumber}" into maintenance.',
        );
      }
      final activeReservations = await _seatRepository
          .listActiveReservationsForSeat(
            session,
            seat.id,
            now,
          );
      if (activeReservations.isNotEmpty) {
        throw ConflictException(
          'Cancel active reservations before placing seat "${seat.seatNumber}" into maintenance.',
        );
      }
    }

    await session.db.transaction((transaction) async {
      final updated = await _seatRepository.updateSeat(
        session,
        seat.copyWith(
          seatNumber: request.seatNumber?.trim() ?? seat.seatNumber,
          rowIndex: request.rowIndex ?? seat.rowIndex,
          colIndex: request.colIndex ?? seat.colIndex,
          seatType: request.seatType ?? seat.seatType,
          status: request.status ?? seat.status,
          hasPowerSocket: request.hasPowerSocket ?? seat.hasPowerSocket,
          hasLocker: request.hasLocker ?? seat.hasLocker,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEAT_UPDATED',
          entityName: 'seats',
          entityId: updated.id,
          newValuesJson:
              '{"seatNumber":"${updated.seatNumber}","status":"${updated.status.name}"}',
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return await getSeatDetail(session, seat.id);
  }

  Future<ApiResponse> deleteSeat(Session session, UuidValue seatId) async {
    final manager = await AuthGuard.requireManager(session);
    final seat = await _requireSeatInLibrary(
      session,
      seatId,
      manager.libraryId,
    );

    final activeAssignments = await _seatRepository
        .listActiveAssignmentsBySeatIds(
          session,
          {seat.id},
        );
    if (activeAssignments.isNotEmpty) {
      throw ConflictException(
        'Cannot delete seat "${seat.seatNumber}" while a student is assigned to it.',
      );
    }

    final now = DateTime.now().toUtc();
    final activeReservations = await _seatRepository
        .listActiveReservationsForSeat(
          session,
          seat.id,
          now,
        );
    if (activeReservations.isNotEmpty) {
      throw ConflictException(
        'Cannot delete seat "${seat.seatNumber}" with active reservations.',
      );
    }

    await session.db.transaction((transaction) async {
      await _seatRepository.updateSeat(
        session,
        seat.copyWith(
          isActive: false,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEAT_DELETED',
          entityName: 'seats',
          entityId: seat.id,
          oldValuesJson: '{"seatNumber":"${seat.seatNumber}"}',
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return ApiResponse(
      success: true,
      message: 'Seat "${seat.seatNumber}" removed successfully.',
    );
  }

  // --------------------------------------------------------------------------
  // Seat Assignment & Release (Transactional)
  // --------------------------------------------------------------------------

  Future<SeatDetailResponse> assignSeat(
    Session session,
    AssignSeatRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    final now = DateTime.now().toUtc();

    await session.db.transaction((transaction) async {
      final seat = await _requireSeatInLibrary(
        session,
        request.seatId,
        manager.libraryId,
        transaction: transaction,
      );

      if (seat.status == SeatStatus.maintenance) {
        throw ConflictException(
          'Seat "${seat.seatNumber}" is under maintenance and cannot be assigned.',
        );
      }

      final activeReservations = await _seatRepository
          .listActiveReservationsForSeat(
            session,
            seat.id,
            now,
            transaction: transaction,
          );
      if (activeReservations.isNotEmpty) {
        throw ConflictException(
          'Seat "${seat.seatNumber}" has an active reservation.',
        );
      }

      final membership = await _seatRepository.findMembershipWithStudent(
        session,
        request.studentMembershipId,
        transaction: transaction,
      );
      if (membership == null ||
          membership.student == null ||
          membership.student!.deletedAt != null) {
        throw NotFoundException('Student membership not found.');
      }
      if (membership.student!.libraryId != manager.libraryId) {
        throw ForbiddenException(
          'Cannot assign a student from another library branch.',
        );
      }
      if (membership.status != MembershipStatus.active) {
        throw ConflictException(
          'Student membership must be active before assigning a seat.',
        );
      }

      final activeAssignments = await _seatRepository
          .listActiveAssignmentsBySeatIds(
            session,
            {seat.id},
            transaction: transaction,
          );

      if (SeatValidator.hasShiftConflict(
        requestedShift: request.shiftTiming,
        activeShifts: activeAssignments.map((a) => a.shiftTiming),
      )) {
        throw ConflictException(
          'Seat "${seat.seatNumber}" already has a conflicting assignment for ${request.shiftTiming.name}.',
        );
      }

      final assignment = await _seatRepository.insertAssignment(
        session,
        SeatAssignment(
          seatId: seat.id,
          studentMembershipId: membership.id,
          assignedFrom: now,
          shiftTiming: request.shiftTiming,
          status: SeatAssignmentStatus.active,
          notes: request.notes?.trim(),
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      if (seat.status != SeatStatus.occupied) {
        await _seatRepository.updateSeat(
          session,
          seat.copyWith(
            status: SeatStatus.occupied,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEAT_ASSIGNED',
          entityName: 'seat_assignments',
          entityId: assignment.id,
          newValuesJson:
              '{"seatId":"${seat.id}","membershipId":"${membership.id}","shift":"${request.shiftTiming.name}"}',
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return await getSeatDetail(session, request.seatId);
  }

  Future<SeatDetailResponse> releaseSeat(
    Session session,
    ReleaseSeatRequest request,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    final now = DateTime.now().toUtc();

    await session.db.transaction((transaction) async {
      final seat = await _requireSeatInLibrary(
        session,
        request.seatId,
        manager.libraryId,
        transaction: transaction,
      );

      final activeAssignments = await _seatRepository
          .listActiveAssignmentsBySeatIds(
            session,
            {seat.id},
            transaction: transaction,
          );

      final toRelease = activeAssignments.where((a) {
        if (request.assignmentId != null) return a.id == request.assignmentId;
        if (request.shiftTiming != null) {
          return a.shiftTiming == request.shiftTiming;
        }
        return true;
      }).toList();

      if (toRelease.isEmpty) {
        throw NotFoundException(
          'No matching active assignment found on seat "${seat.seatNumber}".',
        );
      }

      for (final assignment in toRelease) {
        await _seatRepository.updateAssignment(
          session,
          assignment.copyWith(
            status: SeatAssignmentStatus.ended,
            assignedUntil: now,
            notes: request.notes?.trim() ?? assignment.notes,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }

      final releasedIds = toRelease.map((a) => a.id).toSet();
      final remainingActive = activeAssignments
          .where((a) => !releasedIds.contains(a.id))
          .toList();

      final activeReservations = await _seatRepository
          .listActiveReservationsForSeat(
            session,
            seat.id,
            now,
            transaction: transaction,
          );

      final nextStatus = seat.status == SeatStatus.maintenance
          ? SeatStatus.maintenance
          : remainingActive.isNotEmpty
          ? SeatStatus.occupied
          : activeReservations.isNotEmpty
          ? SeatStatus.reserved
          : SeatStatus.vacant;

      await _seatRepository.updateSeat(
        session,
        seat.copyWith(
          status: nextStatus,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await _managerRepository.logAudit(
        session,
        AuditLog(
          libraryId: manager.libraryId,
          actorId: manager.id,
          action: 'SEAT_RELEASED',
          entityName: 'seats',
          entityId: seat.id,
          newValuesJson:
              '{"releasedCount":${toRelease.length},"nextStatus":"${nextStatus.name}"}',
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return await getSeatDetail(session, request.seatId);
  }

  Future<List<AssignableMembershipInfo>> listAssignableMemberships(
    Session session,
  ) async {
    final manager = await AuthGuard.requireManager(session);
    final memberships = await _seatRepository.listActiveMembershipsByLibrary(
      session,
      manager.libraryId,
    );

    return memberships
        .where((m) => m.student != null)
        .map(
          (m) => AssignableMembershipInfo(
            membershipId: m.id,
            studentId: m.studentId,
            studentName: m.student!.fullName,
            studentPhone: m.student!.phone,
            planName: m.feePlan?.name ?? 'Standard Plan',
            endDate: m.endDate,
          ),
        )
        .toList();
  }

  // --------------------------------------------------------------------------
  // Helpers
  // --------------------------------------------------------------------------

  Future<Section> _requireSectionInLibrary(
    Session session,
    UuidValue sectionId,
    UuidValue libraryId, {
    Transaction? transaction,
  }) async {
    final section = await _seatRepository.findSectionById(
      session,
      sectionId,
      transaction: transaction,
    );
    if (section == null || !section.isActive || section.floor == null) {
      throw NotFoundException('Section not found.');
    }
    if (section.floor!.libraryId != libraryId) {
      throw ForbiddenException(
        'You do not have permission to access sections of another library.',
      );
    }
    return section;
  }

  Future<Seat> _requireSeatInLibrary(
    Session session,
    UuidValue seatId,
    UuidValue libraryId, {
    Transaction? transaction,
  }) async {
    final seat = await _seatRepository.findSeatById(
      session,
      seatId,
      transaction: transaction,
    );
    if (seat == null ||
        !seat.isActive ||
        seat.section == null ||
        seat.section!.floor == null) {
      throw NotFoundException('Seat not found.');
    }
    if (seat.section!.floor!.libraryId != libraryId) {
      throw ForbiddenException(
        'You do not have permission to access seats of another library.',
      );
    }
    return seat;
  }

  List<SeatAssignmentInfo> _mapAssignmentInfos(
    List<SeatAssignment> assignments,
  ) {
    return assignments.map((a) {
      final student = a.studentMembership?.student;
      return SeatAssignmentInfo(
        assignment: a,
        studentName: student?.fullName ?? 'Assigned Student',
        studentEmail: student?.email ?? '',
        studentPhone: student?.phone ?? '',
      );
    }).toList();
  }
}
