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
import '../../entities/seat.dart' as _i2;
import '../../entities/floor.dart' as _i3;
import '../../entities/section.dart' as _i4;
import '../../dtos/seat/seat_assignment_info.dart' as _i5;
import 'package:library_manager_server/src/generated/protocol.dart' as _i6;

abstract class SeatDetailResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SeatDetailResponse._({
    required this.seat,
    required this.floor,
    required this.section,
    required this.activeAssignments,
  });

  factory SeatDetailResponse({
    required _i2.Seat seat,
    required _i3.Floor floor,
    required _i4.Section section,
    required List<_i5.SeatAssignmentInfo> activeAssignments,
  }) = _SeatDetailResponseImpl;

  factory SeatDetailResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatDetailResponse(
      seat: _i6.Protocol().deserialize<_i2.Seat>(jsonSerialization['seat']),
      floor: _i6.Protocol().deserialize<_i3.Floor>(jsonSerialization['floor']),
      section: _i6.Protocol().deserialize<_i4.Section>(
        jsonSerialization['section'],
      ),
      activeAssignments: _i6.Protocol()
          .deserialize<List<_i5.SeatAssignmentInfo>>(
            jsonSerialization['activeAssignments'],
          ),
    );
  }

  _i2.Seat seat;

  _i3.Floor floor;

  _i4.Section section;

  List<_i5.SeatAssignmentInfo> activeAssignments;

  /// Returns a shallow copy of this [SeatDetailResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatDetailResponse copyWith({
    _i2.Seat? seat,
    _i3.Floor? floor,
    _i4.Section? section,
    List<_i5.SeatAssignmentInfo>? activeAssignments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatDetailResponse',
      'seat': seat.toJson(),
      'floor': floor.toJson(),
      'section': section.toJson(),
      'activeAssignments': activeAssignments.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatDetailResponse',
      'seat': seat.toJsonForProtocol(),
      'floor': floor.toJsonForProtocol(),
      'section': section.toJsonForProtocol(),
      'activeAssignments': activeAssignments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SeatDetailResponseImpl extends SeatDetailResponse {
  _SeatDetailResponseImpl({
    required _i2.Seat seat,
    required _i3.Floor floor,
    required _i4.Section section,
    required List<_i5.SeatAssignmentInfo> activeAssignments,
  }) : super._(
         seat: seat,
         floor: floor,
         section: section,
         activeAssignments: activeAssignments,
       );

  /// Returns a shallow copy of this [SeatDetailResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatDetailResponse copyWith({
    _i2.Seat? seat,
    _i3.Floor? floor,
    _i4.Section? section,
    List<_i5.SeatAssignmentInfo>? activeAssignments,
  }) {
    return SeatDetailResponse(
      seat: seat ?? this.seat.copyWith(),
      floor: floor ?? this.floor.copyWith(),
      section: section ?? this.section.copyWith(),
      activeAssignments:
          activeAssignments ??
          this.activeAssignments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
