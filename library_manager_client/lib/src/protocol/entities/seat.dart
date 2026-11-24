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
import '../entities/section.dart' as _i2;
import '../enums/seat_type.dart' as _i3;
import '../enums/seat_status.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class Seat implements _i1.SerializableModel {
  Seat._({
    _i1.UuidValue? id,
    required this.sectionId,
    this.section,
    required this.seatNumber,
    required this.rowIndex,
    required this.colIndex,
    required this.seatType,
    required this.status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       hasPowerSocket = hasPowerSocket ?? true,
       hasLocker = hasLocker ?? false,
       isActive = isActive ?? true;

  factory Seat({
    _i1.UuidValue? id,
    required _i1.UuidValue sectionId,
    _i2.Section? section,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i3.SeatType seatType,
    required _i4.SeatStatus status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatImpl;

  factory Seat.fromJson(Map<String, dynamic> jsonSerialization) {
    return Seat(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      sectionId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['sectionId'],
      ),
      section: jsonSerialization['section'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Section>(
              jsonSerialization['section'],
            ),
      seatNumber: jsonSerialization['seatNumber'] as String,
      rowIndex: jsonSerialization['rowIndex'] as int,
      colIndex: jsonSerialization['colIndex'] as int,
      seatType: _i3.SeatType.fromJson(
        (jsonSerialization['seatType'] as String),
      ),
      status: _i4.SeatStatus.fromJson((jsonSerialization['status'] as String)),
      hasPowerSocket: jsonSerialization['hasPowerSocket'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPowerSocket']),
      hasLocker: jsonSerialization['hasLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasLocker']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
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

  _i1.UuidValue sectionId;

  _i2.Section? section;

  String seatNumber;

  int rowIndex;

  int colIndex;

  _i3.SeatType seatType;

  _i4.SeatStatus status;

  bool hasPowerSocket;

  bool hasLocker;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Seat]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Seat copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? sectionId,
    _i2.Section? section,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i3.SeatType? seatType,
    _i4.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Seat',
      'id': id.toJson(),
      'sectionId': sectionId.toJson(),
      if (section != null) 'section': section?.toJson(),
      'seatNumber': seatNumber,
      'rowIndex': rowIndex,
      'colIndex': colIndex,
      'seatType': seatType.toJson(),
      'status': status.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
      'isActive': isActive,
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

class _SeatImpl extends Seat {
  _SeatImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue sectionId,
    _i2.Section? section,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i3.SeatType seatType,
    required _i4.SeatStatus status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         sectionId: sectionId,
         section: section,
         seatNumber: seatNumber,
         rowIndex: rowIndex,
         colIndex: colIndex,
         seatType: seatType,
         status: status,
         hasPowerSocket: hasPowerSocket,
         hasLocker: hasLocker,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Seat]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Seat copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? sectionId,
    Object? section = _Undefined,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i3.SeatType? seatType,
    _i4.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Seat(
      id: id ?? this.id,
      sectionId: sectionId ?? this.sectionId,
      section: section is _i2.Section? ? section : this.section?.copyWith(),
      seatNumber: seatNumber ?? this.seatNumber,
      rowIndex: rowIndex ?? this.rowIndex,
      colIndex: colIndex ?? this.colIndex,
      seatType: seatType ?? this.seatType,
      status: status ?? this.status,
      hasPowerSocket: hasPowerSocket ?? this.hasPowerSocket,
      hasLocker: hasLocker ?? this.hasLocker,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
