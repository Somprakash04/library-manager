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

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../entities/seat.dart' as _i2;
import '../entities/student_membership.dart' as _i3;
import '../enums/shift_timing.dart' as _i4;
import '../enums/seat_assignment_status.dart' as _i5;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i6;

abstract class SeatAssignment implements _i1.SerializableModel {
  SeatAssignment._({
    _i1.UuidValue? id,
    required this.seatId,
    this.seat,
    required this.studentMembershipId,
    this.studentMembership,
    required this.assignedFrom,
    this.assignedUntil,
    required this.shiftTiming,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj();

  factory SeatAssignment({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentMembershipId,
    _i3.StudentMembership? studentMembership,
    required DateTime assignedFrom,
    DateTime? assignedUntil,
    required _i4.ShiftTiming shiftTiming,
    required _i5.SeatAssignmentStatus status,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatAssignmentImpl;

  factory SeatAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatAssignment(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      seat: jsonSerialization['seat'] == null
          ? null
          : _i6.Protocol().deserialize<_i2.Seat>(jsonSerialization['seat']),
      studentMembershipId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentMembershipId'],
      ),
      studentMembership: jsonSerialization['studentMembership'] == null
          ? null
          : _i6.Protocol().deserialize<_i3.StudentMembership>(
              jsonSerialization['studentMembership'],
            ),
      assignedFrom: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['assignedFrom'],
      ),
      assignedUntil: jsonSerialization['assignedUntil'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['assignedUntil'],
            ),
      shiftTiming: _i4.ShiftTiming.fromJson(
        (jsonSerialization['shiftTiming'] as String),
      ),
      status: _i5.SeatAssignmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The id of the object.
  _i1.UuidValue id;

  _i1.UuidValue seatId;

  _i2.Seat? seat;

  _i1.UuidValue studentMembershipId;

  _i3.StudentMembership? studentMembership;

  DateTime assignedFrom;

  DateTime? assignedUntil;

  _i4.ShiftTiming shiftTiming;

  _i5.SeatAssignmentStatus status;

  String? notes;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SeatAssignment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatAssignment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    _i2.Seat? seat,
    _i1.UuidValue? studentMembershipId,
    _i3.StudentMembership? studentMembership,
    DateTime? assignedFrom,
    DateTime? assignedUntil,
    _i4.ShiftTiming? shiftTiming,
    _i5.SeatAssignmentStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatAssignment',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      if (studentMembership != null)
        'studentMembership': studentMembership?.toJson(),
      'assignedFrom': assignedFrom.toJson(),
      if (assignedUntil != null) 'assignedUntil': assignedUntil?.toJson(),
      'shiftTiming': shiftTiming.toJson(),
      'status': status.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatAssignmentImpl extends SeatAssignment {
  _SeatAssignmentImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentMembershipId,
    _i3.StudentMembership? studentMembership,
    required DateTime assignedFrom,
    DateTime? assignedUntil,
    required _i4.ShiftTiming shiftTiming,
    required _i5.SeatAssignmentStatus status,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         seatId: seatId,
         seat: seat,
         studentMembershipId: studentMembershipId,
         studentMembership: studentMembership,
         assignedFrom: assignedFrom,
         assignedUntil: assignedUntil,
         shiftTiming: shiftTiming,
         status: status,
         notes: notes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SeatAssignment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatAssignment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    Object? seat = _Undefined,
    _i1.UuidValue? studentMembershipId,
    Object? studentMembership = _Undefined,
    DateTime? assignedFrom,
    Object? assignedUntil = _Undefined,
    _i4.ShiftTiming? shiftTiming,
    _i5.SeatAssignmentStatus? status,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SeatAssignment(
      id: id ?? this.id,
      seatId: seatId ?? this.seatId,
      seat: seat is _i2.Seat? ? seat : this.seat?.copyWith(),
      studentMembershipId: studentMembershipId ?? this.studentMembershipId,
      studentMembership: studentMembership is _i3.StudentMembership?
          ? studentMembership
          : this.studentMembership?.copyWith(),
      assignedFrom: assignedFrom ?? this.assignedFrom,
      assignedUntil: assignedUntil is DateTime?
          ? assignedUntil
          : this.assignedUntil,
      shiftTiming: shiftTiming ?? this.shiftTiming,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
