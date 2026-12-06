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
import '../../enums/seat_status.dart' as _i2;
import '../../enums/seat_type.dart' as _i3;
import '../../enums/shift_timing.dart' as _i4;

abstract class SeatFilterRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SeatFilterRequest._({
    this.floorId,
    this.sectionId,
    this.status,
    this.seatType,
    this.shiftTiming,
    this.searchQuery,
  });

  factory SeatFilterRequest({
    _i1.UuidValue? floorId,
    _i1.UuidValue? sectionId,
    _i2.SeatStatus? status,
    _i3.SeatType? seatType,
    _i4.ShiftTiming? shiftTiming,
    String? searchQuery,
  }) = _SeatFilterRequestImpl;

  factory SeatFilterRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatFilterRequest(
      floorId: jsonSerialization['floorId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['floorId']),
      sectionId: jsonSerialization['sectionId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['sectionId']),
      status: jsonSerialization['status'] == null
          ? null
          : _i2.SeatStatus.fromJson((jsonSerialization['status'] as String)),
      seatType: jsonSerialization['seatType'] == null
          ? null
          : _i3.SeatType.fromJson((jsonSerialization['seatType'] as String)),
      shiftTiming: jsonSerialization['shiftTiming'] == null
          ? null
          : _i4.ShiftTiming.fromJson(
              (jsonSerialization['shiftTiming'] as String),
            ),
      searchQuery: jsonSerialization['searchQuery'] as String?,
    );
  }

  _i1.UuidValue? floorId;

  _i1.UuidValue? sectionId;

  _i2.SeatStatus? status;

  _i3.SeatType? seatType;

  _i4.ShiftTiming? shiftTiming;

  String? searchQuery;

  /// Returns a shallow copy of this [SeatFilterRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatFilterRequest copyWith({
    _i1.UuidValue? floorId,
    _i1.UuidValue? sectionId,
    _i2.SeatStatus? status,
    _i3.SeatType? seatType,
    _i4.ShiftTiming? shiftTiming,
    String? searchQuery,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatFilterRequest',
      if (floorId != null) 'floorId': floorId?.toJson(),
      if (sectionId != null) 'sectionId': sectionId?.toJson(),
      if (status != null) 'status': status?.toJson(),
      if (seatType != null) 'seatType': seatType?.toJson(),
      if (shiftTiming != null) 'shiftTiming': shiftTiming?.toJson(),
      if (searchQuery != null) 'searchQuery': searchQuery,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatFilterRequest',
      if (floorId != null) 'floorId': floorId?.toJson(),
      if (sectionId != null) 'sectionId': sectionId?.toJson(),
      if (status != null) 'status': status?.toJson(),
      if (seatType != null) 'seatType': seatType?.toJson(),
      if (shiftTiming != null) 'shiftTiming': shiftTiming?.toJson(),
      if (searchQuery != null) 'searchQuery': searchQuery,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatFilterRequestImpl extends SeatFilterRequest {
  _SeatFilterRequestImpl({
    _i1.UuidValue? floorId,
    _i1.UuidValue? sectionId,
    _i2.SeatStatus? status,
    _i3.SeatType? seatType,
    _i4.ShiftTiming? shiftTiming,
    String? searchQuery,
  }) : super._(
         floorId: floorId,
         sectionId: sectionId,
         status: status,
         seatType: seatType,
         shiftTiming: shiftTiming,
         searchQuery: searchQuery,
       );

  /// Returns a shallow copy of this [SeatFilterRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatFilterRequest copyWith({
    Object? floorId = _Undefined,
    Object? sectionId = _Undefined,
    Object? status = _Undefined,
    Object? seatType = _Undefined,
    Object? shiftTiming = _Undefined,
    Object? searchQuery = _Undefined,
  }) {
    return SeatFilterRequest(
      floorId: floorId is _i1.UuidValue? ? floorId : this.floorId,
      sectionId: sectionId is _i1.UuidValue? ? sectionId : this.sectionId,
      status: status is _i2.SeatStatus? ? status : this.status,
      seatType: seatType is _i3.SeatType? ? seatType : this.seatType,
      shiftTiming: shiftTiming is _i4.ShiftTiming?
          ? shiftTiming
          : this.shiftTiming,
      searchQuery: searchQuery is String? ? searchQuery : this.searchQuery,
    );
  }
}
