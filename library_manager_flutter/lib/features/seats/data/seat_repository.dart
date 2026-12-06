import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/network/serverpod_client.dart';

final seatRepositoryProvider = Provider<SeatRemoteRepository>((ref) {
  return SeatRemoteRepository(ref.watch(serverpodClientProvider));
});

/// Remote repository wrapping Serverpod `FloorEndpoint` and `SeatEndpoint`.
class SeatRemoteRepository {
  final Client _client;

  const SeatRemoteRepository(this._client);

  Future<FloorLayoutResponse> getFloorLayout({
    SeatFilterRequest? filter,
  }) async {
    try {
      return await _client.seat.getFloorLayout(filter: filter);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<Floor> createFloor(CreateFloorRequest request) async {
    try {
      return await _client.floor.createFloor(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<Section> createSection(CreateSectionRequest request) async {
    try {
      return await _client.floor.createSection(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<SeatDetailResponse> createSeat(CreateSeatRequest request) async {
    try {
      return await _client.seat.createSeat(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<List<Seat>> bulkCreateSeats(BulkCreateSeatsRequest request) async {
    try {
      return await _client.seat.bulkCreateSeats(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<SeatDetailResponse> updateSeat(UpdateSeatRequest request) async {
    try {
      return await _client.seat.updateSeat(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<ApiResponse> deleteSeat(UuidValue seatId) async {
    try {
      return await _client.seat.deleteSeat(seatId);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<SeatDetailResponse> assignSeat(AssignSeatRequest request) async {
    try {
      return await _client.seat.assignSeat(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<SeatDetailResponse> releaseSeat(ReleaseSeatRequest request) async {
    try {
      return await _client.seat.releaseSeat(request);
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }

  Future<List<AssignableMembershipInfo>> listAssignableMemberships() async {
    try {
      return await _client.seat.listAssignableMemberships();
    } catch (e) {
      throw AppFailure.fromError(e);
    }
  }
}
