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

abstract class AssignableMembershipInfo
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AssignableMembershipInfo._({
    required this.membershipId,
    required this.studentId,
    required this.studentName,
    required this.studentPhone,
    required this.planName,
    required this.endDate,
  });

  factory AssignableMembershipInfo({
    required _i1.UuidValue membershipId,
    required _i1.UuidValue studentId,
    required String studentName,
    required String studentPhone,
    required String planName,
    required DateTime endDate,
  }) = _AssignableMembershipInfoImpl;

  factory AssignableMembershipInfo.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssignableMembershipInfo(
      membershipId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['membershipId'],
      ),
      studentId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentId'],
      ),
      studentName: jsonSerialization['studentName'] as String,
      studentPhone: jsonSerialization['studentPhone'] as String,
      planName: jsonSerialization['planName'] as String,
      endDate: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
    );
  }

  _i1.UuidValue membershipId;

  _i1.UuidValue studentId;

  String studentName;

  String studentPhone;

  String planName;

  DateTime endDate;

  /// Returns a shallow copy of this [AssignableMembershipInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AssignableMembershipInfo copyWith({
    _i1.UuidValue? membershipId,
    _i1.UuidValue? studentId,
    String? studentName,
    String? studentPhone,
    String? planName,
    DateTime? endDate,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignableMembershipInfo',
      'membershipId': membershipId.toJson(),
      'studentId': studentId.toJson(),
      'studentName': studentName,
      'studentPhone': studentPhone,
      'planName': planName,
      'endDate': endDate.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignableMembershipInfo',
      'membershipId': membershipId.toJson(),
      'studentId': studentId.toJson(),
      'studentName': studentName,
      'studentPhone': studentPhone,
      'planName': planName,
      'endDate': endDate.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _AssignableMembershipInfoImpl extends AssignableMembershipInfo {
  _AssignableMembershipInfoImpl({
    required _i1.UuidValue membershipId,
    required _i1.UuidValue studentId,
    required String studentName,
    required String studentPhone,
    required String planName,
    required DateTime endDate,
  }) : super._(
         membershipId: membershipId,
         studentId: studentId,
         studentName: studentName,
         studentPhone: studentPhone,
         planName: planName,
         endDate: endDate,
       );

  /// Returns a shallow copy of this [AssignableMembershipInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AssignableMembershipInfo copyWith({
    _i1.UuidValue? membershipId,
    _i1.UuidValue? studentId,
    String? studentName,
    String? studentPhone,
    String? planName,
    DateTime? endDate,
  }) {
    return AssignableMembershipInfo(
      membershipId: membershipId ?? this.membershipId,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      studentPhone: studentPhone ?? this.studentPhone,
      planName: planName ?? this.planName,
      endDate: endDate ?? this.endDate,
    );
  }
}
