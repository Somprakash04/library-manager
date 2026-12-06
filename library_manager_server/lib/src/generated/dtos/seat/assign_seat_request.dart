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

abstract class AssignSeatRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AssignSeatRequest._({
    required this.seatId,
    required this.studentMembershipId,
    required this.shiftTiming,
    this.notes,
  });

  factory AssignSeatRequest({
    required _i1.UuidValue seatId,
    required _i1.UuidValue studentMembershipId,
    required _i2.ShiftTiming shiftTiming,
    String? notes,
  }) = _AssignSeatRequestImpl;

  factory AssignSeatRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssignSeatRequest(
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      studentMembershipId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentMembershipId'],
      ),
      shiftTiming: _i2.ShiftTiming.fromJson(
        (jsonSerialization['shiftTiming'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
    );
  }

  _i1.UuidValue seatId;

  _i1.UuidValue studentMembershipId;

  _i2.ShiftTiming shiftTiming;

  String? notes;

  /// Returns a shallow copy of this [AssignSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssignSeatRequest copyWith({
    _i1.UuidValue? seatId,
    _i1.UuidValue? studentMembershipId,
    _i2.ShiftTiming? shiftTiming,
    String? notes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignSeatRequest',
      'seatId': seatId.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      'shiftTiming': shiftTiming.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignSeatRequest',
      'seatId': seatId.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      'shiftTiming': shiftTiming.toJson(),
      if (notes != null) 'notes': notes,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignSeatRequestImpl extends AssignSeatRequest {
  _AssignSeatRequestImpl({
    required _i1.UuidValue seatId,
    required _i1.UuidValue studentMembershipId,
    required _i2.ShiftTiming shiftTiming,
    String? notes,
  }) : super._(
         seatId: seatId,
         studentMembershipId: studentMembershipId,
         shiftTiming: shiftTiming,
         notes: notes,
       );

  /// Returns a shallow copy of this [AssignSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssignSeatRequest copyWith({
    _i1.UuidValue? seatId,
    _i1.UuidValue? studentMembershipId,
    _i2.ShiftTiming? shiftTiming,
    Object? notes = _Undefined,
  }) {
    return AssignSeatRequest(
      seatId: seatId ?? this.seatId,
      studentMembershipId: studentMembershipId ?? this.studentMembershipId,
      shiftTiming: shiftTiming ?? this.shiftTiming,
      notes: notes is String? ? notes : this.notes,
    );
  }
}
