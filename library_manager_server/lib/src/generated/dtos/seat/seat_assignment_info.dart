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
import '../../entities/seat_assignment.dart' as _i2;
import 'package:library_manager_server/src/generated/protocol.dart' as _i3;

abstract class SeatAssignmentInfo
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SeatAssignmentInfo._({
    required this.assignment,
    required this.studentName,
    required this.studentEmail,
    required this.studentPhone,
  });

  factory SeatAssignmentInfo({
    required _i2.SeatAssignment assignment,
    required String studentName,
    required String studentEmail,
    required String studentPhone,
  }) = _SeatAssignmentInfoImpl;

  factory SeatAssignmentInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatAssignmentInfo(
      assignment: _i3.Protocol().deserialize<_i2.SeatAssignment>(
        jsonSerialization['assignment'],
      ),
      studentName: jsonSerialization['studentName'] as String,
      studentEmail: jsonSerialization['studentEmail'] as String,
      studentPhone: jsonSerialization['studentPhone'] as String,
    );
  }

  _i2.SeatAssignment assignment;

  String studentName;

  String studentEmail;

  String studentPhone;

  /// Returns a shallow copy of this [SeatAssignmentInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatAssignmentInfo copyWith({
    _i2.SeatAssignment? assignment,
    String? studentName,
    String? studentEmail,
    String? studentPhone,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatAssignmentInfo',
      'assignment': assignment.toJson(),
      'studentName': studentName,
      'studentEmail': studentEmail,
      'studentPhone': studentPhone,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatAssignmentInfo',
      'assignment': assignment.toJsonForProtocol(),
      'studentName': studentName,
      'studentEmail': studentEmail,
      'studentPhone': studentPhone,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SeatAssignmentInfoImpl extends SeatAssignmentInfo {
  _SeatAssignmentInfoImpl({
    required _i2.SeatAssignment assignment,
    required String studentName,
    required String studentEmail,
    required String studentPhone,
  }) : super._(
         assignment: assignment,
         studentName: studentName,
         studentEmail: studentEmail,
         studentPhone: studentPhone,
       );

  /// Returns a shallow copy of this [SeatAssignmentInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatAssignmentInfo copyWith({
    _i2.SeatAssignment? assignment,
    String? studentName,
    String? studentEmail,
    String? studentPhone,
  }) {
    return SeatAssignmentInfo(
      assignment: assignment ?? this.assignment.copyWith(),
      studentName: studentName ?? this.studentName,
      studentEmail: studentEmail ?? this.studentEmail,
      studentPhone: studentPhone ?? this.studentPhone,
    );
  }
}
