import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/seat_service.dart';

/// Thin controller exposing Seat CRUD, visual floor layout queries,
/// and transactional seat assignment / release endpoints.
class SeatEndpoint extends Endpoint {
  final SeatService _seatService = SeatService();

  Future<SeatDetailResponse> createSeat(
    Session session,
    CreateSeatRequest request,
  ) async {
    return await _seatService.createSeat(session, request);
  }

  Future<List<Seat>> bulkCreateSeats(
    Session session,
    BulkCreateSeatsRequest request,
  ) async {
    return await _seatService.bulkCreateSeats(session, request);
  }

  Future<FloorLayoutResponse> getFloorLayout(
    Session session, {
    SeatFilterRequest? filter,
  }) async {
    return await _seatService.getFloorLayout(session, filter: filter);
  }

  Future<SeatDetailResponse> getSeat(
    Session session,
    UuidValue seatId,
  ) async {
    return await _seatService.getSeatDetail(session, seatId);
  }

  Future<SeatDetailResponse> updateSeat(
    Session session,
    UpdateSeatRequest request,
  ) async {
    return await _seatService.updateSeat(session, request);
  }

  Future<ApiResponse> deleteSeat(
    Session session,
    UuidValue seatId,
  ) async {
    return await _seatService.deleteSeat(session, seatId);
  }

  Future<SeatDetailResponse> assignSeat(
    Session session,
    AssignSeatRequest request,
  ) async {
    return await _seatService.assignSeat(session, request);
  }

  Future<SeatDetailResponse> releaseSeat(
    Session session,
    ReleaseSeatRequest request,
  ) async {
    return await _seatService.releaseSeat(session, request);
  }

  Future<List<AssignableMembershipInfo>> listAssignableMemberships(
    Session session,
  ) async {
    return await _seatService.listAssignableMemberships(session);
  }
}
