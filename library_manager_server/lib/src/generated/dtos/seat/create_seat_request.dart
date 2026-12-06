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

abstract class CreateSeatRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CreateSeatRequest._({
    required this.sectionId,
    required this.seatNumber,
    required this.rowIndex,
    required this.colIndex,
    required this.seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) : hasPowerSocket = hasPowerSocket ?? true,
       hasLocker = hasLocker ?? false;

  factory CreateSeatRequest({
    required _i1.UuidValue sectionId,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i2.SeatType seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) = _CreateSeatRequestImpl;

  factory CreateSeatRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreateSeatRequest(
      sectionId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['sectionId'],
      ),
      seatNumber: jsonSerialization['seatNumber'] as String,
      rowIndex: jsonSerialization['rowIndex'] as int,
      colIndex: jsonSerialization['colIndex'] as int,
      seatType: _i2.SeatType.fromJson(
        (jsonSerialization['seatType'] as String),
      ),
      hasPowerSocket: jsonSerialization['hasPowerSocket'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPowerSocket']),
      hasLocker: jsonSerialization['hasLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasLocker']),
    );
  }

  _i1.UuidValue sectionId;

  String seatNumber;

  int rowIndex;

  int colIndex;

  _i2.SeatType seatType;

  bool hasPowerSocket;

  bool hasLocker;

  /// Returns a shallow copy of this [CreateSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CreateSeatRequest copyWith({
    _i1.UuidValue? sectionId,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i2.SeatType? seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateSeatRequest',
      'sectionId': sectionId.toJson(),
      'seatNumber': seatNumber,
      'rowIndex': rowIndex,
      'colIndex': colIndex,
      'seatType': seatType.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateSeatRequest',
      'sectionId': sectionId.toJson(),
      'seatNumber': seatNumber,
      'rowIndex': rowIndex,
      'colIndex': colIndex,
      'seatType': seatType.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _CreateSeatRequestImpl extends CreateSeatRequest {
  _CreateSeatRequestImpl({
    required _i1.UuidValue sectionId,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i2.SeatType seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) : super._(
         sectionId: sectionId,
         seatNumber: seatNumber,
         rowIndex: rowIndex,
         colIndex: colIndex,
         seatType: seatType,
         hasPowerSocket: hasPowerSocket,
         hasLocker: hasLocker,
       );

  /// Returns a shallow copy of this [CreateSeatRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CreateSeatRequest copyWith({
    _i1.UuidValue? sectionId,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i2.SeatType? seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) {
    return CreateSeatRequest(
      sectionId: sectionId ?? this.sectionId,
      seatNumber: seatNumber ?? this.seatNumber,
      rowIndex: rowIndex ?? this.rowIndex,
      colIndex: colIndex ?? this.colIndex,
      seatType: seatType ?? this.seatType,
      hasPowerSocket: hasPowerSocket ?? this.hasPowerSocket,
      hasLocker: hasLocker ?? this.hasLocker,
    );
  }
}
