import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/seat_service.dart';

/// Thin controller exposing Floor and Section management operations.
class FloorEndpoint extends Endpoint {
  final SeatService _seatService = SeatService();

  Future<Floor> createFloor(
    Session session,
    CreateFloorRequest request,
  ) async {
    return await _seatService.createFloor(session, request);
  }

  Future<List<Floor>> listFloors(Session session) async {
    return await _seatService.listFloors(session);
  }

  Future<Section> createSection(
    Session session,
    CreateSectionRequest request,
  ) async {
    return await _seatService.createSection(session, request);
  }

  Future<List<Section>> listSections(
    Session session, {
    UuidValue? floorId,
  }) async {
    return await _seatService.listSections(session, floorId: floorId);
  }
}
