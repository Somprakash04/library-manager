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
import '../../enums/seat_type.dart' as _i2;
import '../../enums/seat_status.dart' as _i3;

abstract class UpdateSeatRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UpdateSeatRequest._({
    required this.seatId,
    this.seatNumber,
    this.rowIndex,
    this.colIndex,
    this.seatType,
    this.status,
    this.hasPowerSocket,
    this.hasLocker,
  });

  factory UpdateSeatRequest({
    required _i1.UuidValue seatId,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i2.SeatType? seatType,
    _i3.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) = _UpdateSeatRequestImpl;

  factory UpdateSeatRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return UpdateSeatRequest(
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      seatNumber: jsonSerialization['seatNumber'] as String?,
      rowIndex: jsonSerialization['rowIndex'] as int?,
      colIndex: jsonSerialization['colIndex'] as int?,
      seatType: jsonSerialization['seatType'] == null
          ? null
          : _i2.SeatType.fromJson((jsonSerialization['seatType'] as String)),
      status: jsonSerialization['status'] == null
          ? null
          : _i3.SeatStatus.fromJson((jsonSerialization['status'] as String)),
      hasPowerSocket: jsonSerialization['hasPowerSocket'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPowerSocket']),
      hasLocker: jsonSerialization['hasLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasLocker']),
    );
  }

  _i1.UuidValue seatId;

  String? seatNumber;

  int? rowIndex;

  int? colIndex;

  _i2.SeatType? seatType;

  _i3.SeatStatus? status;

  bool? hasPowerSocket;

  bool? hasLocker;

  /// Returns a shallow copy of this [UpdateSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UpdateSeatRequest copyWith({
    _i1.UuidValue? seatId,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i2.SeatType? seatType,
    _i3.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UpdateSeatRequest',
      'seatId': seatId.toJson(),
      if (seatNumber != null) 'seatNumber': seatNumber,
      if (rowIndex != null) 'rowIndex': rowIndex,
      if (colIndex != null) 'colIndex': colIndex,
      if (seatType != null) 'seatType': seatType?.toJson(),
      if (status != null) 'status': status?.toJson(),
      if (hasPowerSocket != null) 'hasPowerSocket': hasPowerSocket,
      if (hasLocker != null) 'hasLocker': hasLocker,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UpdateSeatRequest',
      'seatId': seatId.toJson(),
      if (seatNumber != null) 'seatNumber': seatNumber,
      if (rowIndex != null) 'rowIndex': rowIndex,
      if (colIndex != null) 'colIndex': colIndex,
      if (seatType != null) 'seatType': seatType?.toJson(),
      if (status != null) 'status': status?.toJson(),
      if (hasPowerSocket != null) 'hasPowerSocket': hasPowerSocket,
      if (hasLocker != null) 'hasLocker': hasLocker,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UpdateSeatRequestImpl extends UpdateSeatRequest {
  _UpdateSeatRequestImpl({
    required _i1.UuidValue seatId,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i2.SeatType? seatType,
    _i3.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) : super._(
         seatId: seatId,
         seatNumber: seatNumber,
         rowIndex: rowIndex,
         colIndex: colIndex,
         seatType: seatType,
         status: status,
         hasPowerSocket: hasPowerSocket,
         hasLocker: hasLocker,
       );

  /// Returns a shallow copy of this [UpdateSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UpdateSeatRequest copyWith({
    _i1.UuidValue? seatId,
    Object? seatNumber = _Undefined,
    Object? rowIndex = _Undefined,
    Object? colIndex = _Undefined,
    Object? seatType = _Undefined,
    Object? status = _Undefined,
    Object? hasPowerSocket = _Undefined,
    Object? hasLocker = _Undefined,
  }) {
    return UpdateSeatRequest(
      seatId: seatId ?? this.seatId,
      seatNumber: seatNumber is String? ? seatNumber : this.seatNumber,
      rowIndex: rowIndex is int? ? rowIndex : this.rowIndex,
      colIndex: colIndex is int? ? colIndex : this.colIndex,
      seatType: seatType is _i2.SeatType? ? seatType : this.seatType,
      status: status is _i3.SeatStatus? ? status : this.status,
      hasPowerSocket: hasPowerSocket is bool?
          ? hasPowerSocket
          : this.hasPowerSocket,
      hasLocker: hasLocker is bool? ? hasLocker : this.hasLocker,
    );
  }
}
