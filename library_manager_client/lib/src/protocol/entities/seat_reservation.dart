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
import '../entities/student.dart' as _i3;
import '../enums/reservation_status.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class SeatReservation implements _i1.SerializableModel {
  SeatReservation._({
    _i1.UuidValue? id,
    required this.seatId,
    this.seat,
    required this.studentId,
    this.student,
    required this.reservedFrom,
    required this.reservedUntil,
    required this.expiresAt,
    double? reservationTokenFee,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       reservationTokenFee = reservationTokenFee ?? 0.0;

  factory SeatReservation({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentId,
    _i3.Student? student,
    required DateTime reservedFrom,
    required DateTime reservedUntil,
    required DateTime expiresAt,
    double? reservationTokenFee,
    required _i4.ReservationStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatReservationImpl;

  factory SeatReservation.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatReservation(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      seat: jsonSerialization['seat'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Seat>(jsonSerialization['seat']),
      studentId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentId'],
      ),
      student: jsonSerialization['student'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Student>(
              jsonSerialization['student'],
            ),
      reservedFrom: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['reservedFrom'],
      ),
      reservedUntil: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['reservedUntil'],
      ),
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      reservationTokenFee: (jsonSerialization['reservationTokenFee'] as num?)
          ?.toDouble(),
      status: _i4.ReservationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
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

  _i1.UuidValue studentId;

  _i3.Student? student;

  DateTime reservedFrom;

  DateTime reservedUntil;

  DateTime expiresAt;

  double reservationTokenFee;

  _i4.ReservationStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SeatReservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatReservation copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    _i2.Seat? seat,
    _i1.UuidValue? studentId,
    _i3.Student? student,
    DateTime? reservedFrom,
    DateTime? reservedUntil,
    DateTime? expiresAt,
    double? reservationTokenFee,
    _i4.ReservationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatReservation',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJson(),
      'studentId': studentId.toJson(),
      if (student != null) 'student': student?.toJson(),
      'reservedFrom': reservedFrom.toJson(),
      'reservedUntil': reservedUntil.toJson(),
      'expiresAt': expiresAt.toJson(),
      'reservationTokenFee': reservationTokenFee,
      'status': status.toJson(),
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

class _SeatReservationImpl extends SeatReservation {
  _SeatReservationImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentId,
    _i3.Student? student,
    required DateTime reservedFrom,
    required DateTime reservedUntil,
    required DateTime expiresAt,
    double? reservationTokenFee,
    required _i4.ReservationStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         seatId: seatId,
         seat: seat,
         studentId: studentId,
         student: student,
         reservedFrom: reservedFrom,
         reservedUntil: reservedUntil,
         expiresAt: expiresAt,
         reservationTokenFee: reservationTokenFee,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SeatReservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatReservation copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    Object? seat = _Undefined,
    _i1.UuidValue? studentId,
    Object? student = _Undefined,
    DateTime? reservedFrom,
    DateTime? reservedUntil,
    DateTime? expiresAt,
    double? reservationTokenFee,
    _i4.ReservationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SeatReservation(
      id: id ?? this.id,
      seatId: seatId ?? this.seatId,
      seat: seat is _i2.Seat? ? seat : this.seat?.copyWith(),
      studentId: studentId ?? this.studentId,
      student: student is _i3.Student? ? student : this.student?.copyWith(),
      reservedFrom: reservedFrom ?? this.reservedFrom,
      reservedUntil: reservedUntil ?? this.reservedUntil,
      expiresAt: expiresAt ?? this.expiresAt,
      reservationTokenFee: reservationTokenFee ?? this.reservationTokenFee,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
