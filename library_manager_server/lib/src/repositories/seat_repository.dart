import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Repository encapsulating database operations for Floors, Sections, Seats,
/// and Seat Assignments. Zero business rules live here.
class SeatDataRepository {
  Future<Floor?> findFloorById(
    Session session,
    UuidValue floorId, {
    Transaction? transaction,
  }) async {
    return await Floor.db.findById(
      session,
      floorId,
      transaction: transaction,
    );
  }

  Future<Floor?> findFloorByNumber(
    Session session,
    UuidValue libraryId,
    int floorNumber, {
    Transaction? transaction,
  }) async {
    return await Floor.db.findFirstRow(
      session,
      where: (t) =>
          t.libraryId.equals(libraryId) & t.floorNumber.equals(floorNumber),
      transaction: transaction,
    );
  }

  Future<List<Floor>> listFloorsByLibrary(
    Session session,
    UuidValue libraryId, {
    Transaction? transaction,
  }) async {
    return await Floor.db.find(
      session,
      where: (t) => t.libraryId.equals(libraryId) & t.isActive.equals(true),
      orderBy: (t) => t.floorNumber,
      transaction: transaction,
    );
  }

  Future<Floor> insertFloor(
    Session session,
    Floor floor, {
    Transaction? transaction,
  }) async {
    return await Floor.db.insertRow(
      session,
      floor,
      transaction: transaction,
    );
  }

  Future<Section?> findSectionById(
    Session session,
    UuidValue sectionId, {
    Transaction? transaction,
  }) async {
    return await Section.db.findById(
      session,
      sectionId,
      include: Section.include(floor: Floor.include()),
      transaction: transaction,
    );
  }

  Future<List<Section>> listSectionsByFloorIds(
    Session session,
    Set<UuidValue> floorIds, {
    Transaction? transaction,
  }) async {
    if (floorIds.isEmpty) return [];
    return await Section.db.find(
      session,
      where: (t) => t.floorId.inSet(floorIds) & t.isActive.equals(true),
      orderBy: (t) => t.name,
      transaction: transaction,
    );
  }

  Future<Section> insertSection(
    Session session,
    Section section, {
    Transaction? transaction,
  }) async {
    return await Section.db.insertRow(
      session,
      section,
      transaction: transaction,
    );
  }

  Future<Section> updateSection(
    Session session,
    Section section, {
    Transaction? transaction,
  }) async {
    return await Section.db.updateRow(
      session,
      section,
      transaction: transaction,
    );
  }

  Future<Seat?> findSeatById(
    Session session,
    UuidValue seatId, {
    Transaction? transaction,
  }) async {
    return await Seat.db.findById(
      session,
      seatId,
      include: Seat.include(
        section: Section.include(
          floor: Floor.include(),
        ),
      ),
      transaction: transaction,
    );
  }

  Future<Seat?> findSeatByNumber(
    Session session,
    UuidValue sectionId,
    String seatNumber, {
    Transaction? transaction,
  }) async {
    return await Seat.db.findFirstRow(
      session,
      where: (t) =>
          t.sectionId.equals(sectionId) &
          t.seatNumber.equals(seatNumber.trim()),
      transaction: transaction,
    );
  }

  Future<List<Seat>> listSeatsBySectionIds(
    Session session,
    Set<UuidValue> sectionIds, {
    SeatStatus? status,
    SeatType? seatType,
    Transaction? transaction,
  }) async {
    if (sectionIds.isEmpty) return [];
    return await Seat.db.find(
      session,
      where: (t) {
        var condition = t.sectionId.inSet(sectionIds) & t.isActive.equals(true);
        if (status != null) {
          condition = condition & t.status.equals(status);
        }
        if (seatType != null) {
          condition = condition & t.seatType.equals(seatType);
        }
        return condition;
      },
      orderByList: (t) => [
        Order(column: t.rowIndex),
        Order(column: t.colIndex),
        Order(column: t.seatNumber),
      ],
      transaction: transaction,
    );
  }

  Future<Seat> insertSeat(
    Session session,
    Seat seat, {
    Transaction? transaction,
  }) async {
    return await Seat.db.insertRow(
      session,
      seat,
      transaction: transaction,
    );
  }

  Future<List<Seat>> insertSeats(
    Session session,
    List<Seat> seats, {
    Transaction? transaction,
  }) async {
    if (seats.isEmpty) return [];
    return await Seat.db.insert(
      session,
      seats,
      transaction: transaction,
    );
  }

  Future<Seat> updateSeat(
    Session session,
    Seat seat, {
    Transaction? transaction,
  }) async {
    return await Seat.db.updateRow(
      session,
      seat,
      transaction: transaction,
    );
  }

  Future<List<SeatAssignment>> listActiveAssignmentsBySeatIds(
    Session session,
    Set<UuidValue> seatIds, {
    Transaction? transaction,
  }) async {
    if (seatIds.isEmpty) return [];
    return await SeatAssignment.db.find(
      session,
      where: (t) =>
          t.seatId.inSet(seatIds) &
          t.status.equals(SeatAssignmentStatus.active),
      include: SeatAssignment.include(
        studentMembership: StudentMembership.include(
          student: Student.include(),
        ),
      ),
      transaction: transaction,
    );
  }

  Future<List<SeatReservation>> listActiveReservationsForSeat(
    Session session,
    UuidValue seatId,
    DateTime now, {
    Transaction? transaction,
  }) async {
    return await SeatReservation.db.find(
      session,
      where: (t) =>
          t.seatId.equals(seatId) &
          t.status.inSet(const {
            ReservationStatus.pending,
            ReservationStatus.confirmed,
          }) &
          (t.expiresAt > now) &
          (t.reservedUntil > now),
      transaction: transaction,
    );
  }

  Future<SeatAssignment> insertAssignment(
    Session session,
    SeatAssignment assignment, {
    Transaction? transaction,
  }) async {
    return await SeatAssignment.db.insertRow(
      session,
      assignment,
      transaction: transaction,
    );
  }

  Future<SeatAssignment> updateAssignment(
    Session session,
    SeatAssignment assignment, {
    Transaction? transaction,
  }) async {
    return await SeatAssignment.db.updateRow(
      session,
      assignment,
      transaction: transaction,
    );
  }

  Future<StudentMembership?> findMembershipWithStudent(
    Session session,
    UuidValue membershipId, {
    Transaction? transaction,
  }) async {
    return await StudentMembership.db.findById(
      session,
      membershipId,
      include: StudentMembership.include(
        student: Student.include(),
        feePlan: FeePlan.include(),
      ),
      transaction: transaction,
    );
  }

  Future<List<StudentMembership>> listActiveMembershipsByLibrary(
    Session session,
    UuidValue libraryId, {
    Transaction? transaction,
  }) async {
    return await StudentMembership.db.find(
      session,
      where: (t) =>
          t.status.equals(MembershipStatus.active) &
          t.student.libraryId.equals(libraryId) &
          t.student.deletedAt.equals(null),
      include: StudentMembership.include(
        student: Student.include(),
        feePlan: FeePlan.include(),
      ),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      transaction: transaction,
    );
  }
}
