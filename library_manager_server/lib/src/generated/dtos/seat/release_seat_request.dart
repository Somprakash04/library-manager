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
import '../../enums/shift_timing.dart' as _i2;

abstract class ReleaseSeatRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ReleaseSeatRequest._({
    required this.seatId,
    this.assignmentId,
    this.shiftTiming,
    this.notes,
  });

  factory ReleaseSeatRequest({
    required _i1.UuidValue seatId,
    _i1.UuidValue? assignmentId,
    _i2.ShiftTiming? shiftTiming,
    String? notes,
  }) = _ReleaseSeatRequestImpl;

  factory ReleaseSeatRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReleaseSeatRequest(
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      assignmentId: jsonSerialization['assignmentId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['assignmentId'],
            ),
      shiftTiming: jsonSerialization['shiftTiming'] == null
          ? null
          : _i2.ShiftTiming.fromJson(
              (jsonSerialization['shiftTiming'] as String),
            ),
      notes: jsonSerialization['notes'] as String?,
    );
  }

  _i1.UuidValue seatId;

  _i1.UuidValue? assignmentId;

  _i2.ShiftTiming? shiftTiming;

  String? notes;

  /// Returns a shallow copy of this [ReleaseSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ReleaseSeatRequest copyWith({
    _i1.UuidValue? seatId,
    _i1.UuidValue? assignmentId,
    _i2.ShiftTiming? shiftTiming,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReleaseSeatRequest',
      'seatId': seatId.toJson(),
      if (assignmentId != null) 'assignmentId': assignmentId?.toJson(),
      if (shiftTiming != null) 'shiftTiming': shiftTiming?.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReleaseSeatRequest',
      'seatId': seatId.toJson(),
      if (assignmentId != null) 'assignmentId': assignmentId?.toJson(),
      if (shiftTiming != null) 'shiftTiming': shiftTiming?.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReleaseSeatRequestImpl extends ReleaseSeatRequest {
  _ReleaseSeatRequestImpl({
    required _i1.UuidValue seatId,
    _i1.UuidValue? assignmentId,
    _i2.ShiftTiming? shiftTiming,
    String? notes,
  }) : super._(
         seatId: seatId,
         assignmentId: assignmentId,
         shiftTiming: shiftTiming,
         notes: notes,
       );

  /// Returns a shallow copy of this [ReleaseSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ReleaseSeatRequest copyWith({
    _i1.UuidValue? seatId,
    Object? assignmentId = _Undefined,
    Object? shiftTiming = _Undefined,
    Object? notes = _Undefined,
  }) {
    return ReleaseSeatRequest(
      seatId: seatId ?? this.seatId,
      assignmentId: assignmentId is _i1.UuidValue?
          ? assignmentId
          : this.assignmentId,
      shiftTiming: shiftTiming is _i2.ShiftTiming?
          ? shiftTiming
          : this.shiftTiming,
      notes: notes is String? ? notes : this.notes,
    );
  }
}
