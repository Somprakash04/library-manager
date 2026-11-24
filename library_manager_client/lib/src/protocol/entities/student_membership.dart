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
import '../entities/student.dart' as _i2;
import '../entities/fee_plan.dart' as _i3;
import '../enums/membership_status.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class StudentMembership implements _i1.SerializableModel {
  StudentMembership._({
    _i1.UuidValue? id,
    required this.studentId,
    this.student,
    required this.feePlanId,
    this.feePlan,
    required this.startDate,
    required this.endDate,
    required this.nextBillingDate,
    required this.agreedAmount,
    double? discountAmount,
    this.discountReason,
    required this.status,
    bool? autoRenew,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       discountAmount = discountAmount ?? 0.0,
       autoRenew = autoRenew ?? true;

  factory StudentMembership({
    _i1.UuidValue? id,
    required _i1.UuidValue studentId,
    _i2.Student? student,
    required _i1.UuidValue feePlanId,
    _i3.FeePlan? feePlan,
    required DateTime startDate,
    required DateTime endDate,
    required DateTime nextBillingDate,
    required double agreedAmount,
    double? discountAmount,
    String? discountReason,
    required _i4.MembershipStatus status,
    bool? autoRenew,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StudentMembershipImpl;

  factory StudentMembership.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentMembership(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      studentId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentId'],
      ),
      student: jsonSerialization['student'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Student>(
              jsonSerialization['student'],
            ),
      feePlanId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['feePlanId'],
      ),
      feePlan: jsonSerialization['feePlan'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.FeePlan>(
              jsonSerialization['feePlan'],
            ),
      startDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
      nextBillingDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextBillingDate'],
      ),
      agreedAmount: (jsonSerialization['agreedAmount'] as num).toDouble(),
      discountAmount: (jsonSerialization['discountAmount'] as num?)?.toDouble(),
      discountReason: jsonSerialization['discountReason'] as String?,
      status: _i4.MembershipStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      autoRenew: jsonSerialization['autoRenew'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['autoRenew']),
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

  _i1.UuidValue studentId;

  _i2.Student? student;

  _i1.UuidValue feePlanId;

  _i3.FeePlan? feePlan;

  DateTime startDate;

  DateTime endDate;

  DateTime nextBillingDate;

  double agreedAmount;

  double discountAmount;

  String? discountReason;

  _i4.MembershipStatus status;

  bool autoRenew;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [StudentMembership]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StudentMembership copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? studentId,
    _i2.Student? student,
    _i1.UuidValue? feePlanId,
    _i3.FeePlan? feePlan,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? nextBillingDate,
    double? agreedAmount,
    double? discountAmount,
    String? discountReason,
    _i4.MembershipStatus? status,
    bool? autoRenew,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentMembership',
      'id': id.toJson(),
      'studentId': studentId.toJson(),
      if (student != null) 'student': student?.toJson(),
      'feePlanId': feePlanId.toJson(),
      if (feePlan != null) 'feePlan': feePlan?.toJson(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'nextBillingDate': nextBillingDate.toJson(),
      'agreedAmount': agreedAmount,
      'discountAmount': discountAmount,
      if (discountReason != null) 'discountReason': discountReason,
      'status': status.toJson(),
      'autoRenew': autoRenew,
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

class _StudentMembershipImpl extends StudentMembership {
  _StudentMembershipImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue studentId,
    _i2.Student? student,
    required _i1.UuidValue feePlanId,
    _i3.FeePlan? feePlan,
    required DateTime startDate,
    required DateTime endDate,
    required DateTime nextBillingDate,
    required double agreedAmount,
    double? discountAmount,
    String? discountReason,
    required _i4.MembershipStatus status,
    bool? autoRenew,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         studentId: studentId,
         student: student,
         feePlanId: feePlanId,
         feePlan: feePlan,
         startDate: startDate,
         endDate: endDate,
         nextBillingDate: nextBillingDate,
         agreedAmount: agreedAmount,
         discountAmount: discountAmount,
         discountReason: discountReason,
         status: status,
         autoRenew: autoRenew,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentMembership]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StudentMembership copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? studentId,
    Object? student = _Undefined,
    _i1.UuidValue? feePlanId,
    Object? feePlan = _Undefined,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? nextBillingDate,
    double? agreedAmount,
    double? discountAmount,
    Object? discountReason = _Undefined,
    _i4.MembershipStatus? status,
    bool? autoRenew,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentMembership(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      student: student is _i2.Student? ? student : this.student?.copyWith(),
      feePlanId: feePlanId ?? this.feePlanId,
      feePlan: feePlan is _i3.FeePlan? ? feePlan : this.feePlan?.copyWith(),
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      nextBillingDate: nextBillingDate ?? this.nextBillingDate,
      agreedAmount: agreedAmount ?? this.agreedAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      discountReason: discountReason is String?
          ? discountReason
          : this.discountReason,
      status: status ?? this.status,
      autoRenew: autoRenew ?? this.autoRenew,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
