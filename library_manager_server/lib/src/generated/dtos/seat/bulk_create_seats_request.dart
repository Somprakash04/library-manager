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

abstract class BulkCreateSeatsRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  BulkCreateSeatsRequest._({
    required this.sectionId,
    required this.prefix,
    required this.rows,
    required this.columns,
    int? startNumber,
    required this.seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) : startNumber = startNumber ?? 1,
       hasPowerSocket = hasPowerSocket ?? true,
       hasLocker = hasLocker ?? false;

  factory BulkCreateSeatsRequest({
    required _i1.UuidValue sectionId,
    required String prefix,
    required int rows,
    required int columns,
    int? startNumber,
    required _i2.SeatType seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) = _BulkCreateSeatsRequestImpl;

  factory BulkCreateSeatsRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return BulkCreateSeatsRequest(
      sectionId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['sectionId'],
      ),
      prefix: jsonSerialization['prefix'] as String,
      rows: jsonSerialization['rows'] as int,
      columns: jsonSerialization['columns'] as int,
      startNumber: jsonSerialization['startNumber'] as int?,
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

  String prefix;

  int rows;

  int columns;

  int startNumber;

  _i2.SeatType seatType;

  bool hasPowerSocket;

  bool hasLocker;

  /// Returns a shallow copy of this [BulkCreateSeatsRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  BulkCreateSeatsRequest copyWith({
    _i1.UuidValue? sectionId,
    String? prefix,
    int? rows,
    int? columns,
    int? startNumber,
    _i2.SeatType? seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BulkCreateSeatsRequest',
      'sectionId': sectionId.toJson(),
      'prefix': prefix,
      'rows': rows,
      'columns': columns,
      'startNumber': startNumber,
      'seatType': seatType.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BulkCreateSeatsRequest',
      'sectionId': sectionId.toJson(),
      'prefix': prefix,
      'rows': rows,
      'columns': columns,
      'startNumber': startNumber,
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

class _BulkCreateSeatsRequestImpl extends BulkCreateSeatsRequest {
  _BulkCreateSeatsRequestImpl({
    required _i1.UuidValue sectionId,
    required String prefix,
    required int rows,
    required int columns,
    int? startNumber,
    required _i2.SeatType seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) : super._(
         sectionId: sectionId,
         prefix: prefix,
         rows: rows,
         columns: columns,
         startNumber: startNumber,
         seatType: seatType,
         hasPowerSocket: hasPowerSocket,
         hasLocker: hasLocker,
       );

  /// Returns a shallow copy of this [BulkCreateSeatsRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  BulkCreateSeatsRequest copyWith({
    _i1.UuidValue? sectionId,
    String? prefix,
    int? rows,
    int? columns,
    int? startNumber,
    _i2.SeatType? seatType,
    bool? hasPowerSocket,
    bool? hasLocker,
  }) {
    return BulkCreateSeatsRequest(
      sectionId: sectionId ?? this.sectionId,
      prefix: prefix ?? this.prefix,
      rows: rows ?? this.rows,
      columns: columns ?? this.columns,
      startNumber: startNumber ?? this.startNumber,
      seatType: seatType ?? this.seatType,
      hasPowerSocket: hasPowerSocket ?? this.hasPowerSocket,
      hasLocker: hasLocker ?? this.hasLocker,
    );
  }
}
