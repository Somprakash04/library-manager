/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;
import '../../entities/floor.dart' as _i2;
import '../../entities/section.dart' as _i3;
import '../../dtos/seat/seat_detail_response.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class FloorLayoutResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  FloorLayoutResponse._({
    required this.floors,
    required this.sections,
    required this.seats,
    required this.totalCount,
    required this.vacantCount,
    required this.occupiedCount,
    required this.reservedCount,
    required this.maintenanceCount,
  });

  factory FloorLayoutResponse({
    required List<_i2.Floor> floors,
    required List<_i3.Section> sections,
    required List<_i4.SeatDetailResponse> seats,
    required int totalCount,
    required int vacantCount,
    required int occupiedCount,
    required int reservedCount,
    required int maintenanceCount,
  }) = _FloorLayoutResponseImpl;

  factory FloorLayoutResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return FloorLayoutResponse(
      floors: _i5.Protocol().deserialize<List<_i2.Floor>>(
        jsonSerialization['floors'],
      ),
      sections: _i5.Protocol().deserialize<List<_i3.Section>>(
        jsonSerialization['sections'],
      ),
      seats: _i5.Protocol().deserialize<List<_i4.SeatDetailResponse>>(
        jsonSerialization['seats'],
      ),
      totalCount: jsonSerialization['totalCount'] as int,
      vacantCount: jsonSerialization['vacantCount'] as int,
      occupiedCount: jsonSerialization['occupiedCount'] as int,
      reservedCount: jsonSerialization['reservedCount'] as int,
      maintenanceCount: jsonSerialization['maintenanceCount'] as int,
    );
  }

  List<_i2.Floor> floors;

  List<_i3.Section> sections;

  List<_i4.SeatDetailResponse> seats;

  int totalCount;

  int vacantCount;

  int occupiedCount;

  int reservedCount;

  int maintenanceCount;

  /// Returns a shallow copy of this [FloorLayoutResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FloorLayoutResponse copyWith({
    List<_i2.Floor>? floors,
    List<_i3.Section>? sections,
    List<_i4.SeatDetailResponse>? seats,
    int? totalCount,
    int? vacantCount,
    int? occupiedCount,
    int? reservedCount,
    int? maintenanceCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FloorLayoutResponse',
      'floors': floors.toJson(valueToJson: (v) => v.toJson()),
      'sections': sections.toJson(valueToJson: (v) => v.toJson()),
      'seats': seats.toJson(valueToJson: (v) => v.toJson()),
      'totalCount': totalCount,
      'vacantCount': vacantCount,
      'occupiedCount': occupiedCount,
      'reservedCount': reservedCount,
      'maintenanceCount': maintenanceCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FloorLayoutResponse',
      'floors': floors.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sections': sections.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'seats': seats.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalCount': totalCount,
      'vacantCount': vacantCount,
      'occupiedCount': occupiedCount,
      'reservedCount': reservedCount,
      'maintenanceCount': maintenanceCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _FloorLayoutResponseImpl extends FloorLayoutResponse {
  _FloorLayoutResponseImpl({
    required List<_i2.Floor> floors,
    required List<_i3.Section> sections,
    required List<_i4.SeatDetailResponse> seats,
    required int totalCount,
    required int vacantCount,
    required int occupiedCount,
    required int reservedCount,
    required int maintenanceCount,
  }) : super._(
         floors: floors,
         sections: sections,
         seats: seats,
         totalCount: totalCount,
         vacantCount: vacantCount,
         occupiedCount: occupiedCount,
         reservedCount: reservedCount,
         maintenanceCount: maintenanceCount,
       );

  /// Returns a shallow copy of this [FloorLayoutResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FloorLayoutResponse copyWith({
    List<_i2.Floor>? floors,
    List<_i3.Section>? sections,
    List<_i4.SeatDetailResponse>? seats,
    int? totalCount,
    int? vacantCount,
    int? occupiedCount,
    int? reservedCount,
    int? maintenanceCount,
  }) {
    return FloorLayoutResponse(
      floors: floors ?? this.floors.map((e0) => e0.copyWith()).toList(),
      sections: sections ?? this.sections.map((e0) => e0.copyWith()).toList(),
      seats: seats ?? this.seats.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
      vacantCount: vacantCount ?? this.vacantCount,
      occupiedCount: occupiedCount ?? this.occupiedCount,
      reservedCount: reservedCount ?? this.reservedCount,
      maintenanceCount: maintenanceCount ?? this.maintenanceCount,
    );
  }
}
