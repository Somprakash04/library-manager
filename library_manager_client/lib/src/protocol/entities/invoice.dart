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
import '../entities/student_membership.dart' as _i2;
import '../enums/invoice_status.dart' as _i3;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i4;

abstract class Invoice implements _i1.SerializableModel {
  Invoice._({
    _i1.UuidValue? id,
    required this.studentMembershipId,
    this.studentMembership,
    required this.invoiceNumber,
    required this.billingPeriodStart,
    required this.billingPeriodEnd,
    required this.issueDate,
    required this.dueDate,
    required this.subtotal,
    double? discountAmount,
    double? lateFeeAmount,
    double? taxAmount,
    required this.totalAmount,
    double? paidAmount,
    required this.balanceAmount,
    required this.status,
    this.pdfUrl,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       discountAmount = discountAmount ?? 0.0,
       lateFeeAmount = lateFeeAmount ?? 0.0,
       taxAmount = taxAmount ?? 0.0,
       paidAmount = paidAmount ?? 0.0;

  factory Invoice({
    _i1.UuidValue? id,
    required _i1.UuidValue studentMembershipId,
    _i2.StudentMembership? studentMembership,
    required String invoiceNumber,
    required DateTime billingPeriodStart,
    required DateTime billingPeriodEnd,
    required DateTime issueDate,
    required DateTime dueDate,
    required double subtotal,
    double? discountAmount,
    double? lateFeeAmount,
    double? taxAmount,
    required double totalAmount,
    double? paidAmount,
    required double balanceAmount,
    required _i3.InvoiceStatus status,
    String? pdfUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _InvoiceImpl;

  factory Invoice.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invoice(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      studentMembershipId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentMembershipId'],
      ),
      studentMembership: jsonSerialization['studentMembership'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.StudentMembership>(
              jsonSerialization['studentMembership'],
            ),
      invoiceNumber: jsonSerialization['invoiceNumber'] as String,
      billingPeriodStart: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['billingPeriodStart'],
      ),
      billingPeriodEnd: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['billingPeriodEnd'],
      ),
      issueDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['issueDate'],
      ),
      dueDate: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      subtotal: (jsonSerialization['subtotal'] as num).toDouble(),
      discountAmount: (jsonSerialization['discountAmount'] as num?)?.toDouble(),
      lateFeeAmount: (jsonSerialization['lateFeeAmount'] as num?)?.toDouble(),
      taxAmount: (jsonSerialization['taxAmount'] as num?)?.toDouble(),
      totalAmount: (jsonSerialization['totalAmount'] as num).toDouble(),
      paidAmount: (jsonSerialization['paidAmount'] as num?)?.toDouble(),
      balanceAmount: (jsonSerialization['balanceAmount'] as num).toDouble(),
      status: _i3.InvoiceStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      pdfUrl: jsonSerialization['pdfUrl'] as String?,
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

  _i1.UuidValue studentMembershipId;

  _i2.StudentMembership? studentMembership;

  String invoiceNumber;

  DateTime billingPeriodStart;

  DateTime billingPeriodEnd;

  DateTime issueDate;

  DateTime dueDate;

  double subtotal;

  double discountAmount;

  double lateFeeAmount;

  double taxAmount;

  double totalAmount;

  double paidAmount;

  double balanceAmount;

  _i3.InvoiceStatus status;

  String? pdfUrl;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Invoice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Invoice copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? studentMembershipId,
    _i2.StudentMembership? studentMembership,
    String? invoiceNumber,
    DateTime? billingPeriodStart,
    DateTime? billingPeriodEnd,
    DateTime? issueDate,
    DateTime? dueDate,
    double? subtotal,
    double? discountAmount,
    double? lateFeeAmount,
    double? taxAmount,
    double? totalAmount,
    double? paidAmount,
    double? balanceAmount,
    _i3.InvoiceStatus? status,
    String? pdfUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invoice',
      'id': id.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      if (studentMembership != null)
        'studentMembership': studentMembership?.toJson(),
      'invoiceNumber': invoiceNumber,
      'billingPeriodStart': billingPeriodStart.toJson(),
      'billingPeriodEnd': billingPeriodEnd.toJson(),
      'issueDate': issueDate.toJson(),
      'dueDate': dueDate.toJson(),
      'subtotal': subtotal,
      'discountAmount': discountAmount,
      'lateFeeAmount': lateFeeAmount,
      'taxAmount': taxAmount,
      'totalAmount': totalAmount,
      'paidAmount': paidAmount,
      'balanceAmount': balanceAmount,
      'status': status.toJson(),
      if (pdfUrl != null) 'pdfUrl': pdfUrl,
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

class _InvoiceImpl extends Invoice {
  _InvoiceImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue studentMembershipId,
    _i2.StudentMembership? studentMembership,
    required String invoiceNumber,
    required DateTime billingPeriodStart,
    required DateTime billingPeriodEnd,
    required DateTime issueDate,
    required DateTime dueDate,
    required double subtotal,
    double? discountAmount,
    double? lateFeeAmount,
    double? taxAmount,
    required double totalAmount,
    double? paidAmount,
    required double balanceAmount,
    required _i3.InvoiceStatus status,
    String? pdfUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         studentMembershipId: studentMembershipId,
         studentMembership: studentMembership,
         invoiceNumber: invoiceNumber,
         billingPeriodStart: billingPeriodStart,
         billingPeriodEnd: billingPeriodEnd,
         issueDate: issueDate,
         dueDate: dueDate,
         subtotal: subtotal,
         discountAmount: discountAmount,
         lateFeeAmount: lateFeeAmount,
         taxAmount: taxAmount,
         totalAmount: totalAmount,
         paidAmount: paidAmount,
         balanceAmount: balanceAmount,
         status: status,
         pdfUrl: pdfUrl,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Invoice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Invoice copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? studentMembershipId,
    Object? studentMembership = _Undefined,
    String? invoiceNumber,
    DateTime? billingPeriodStart,
    DateTime? billingPeriodEnd,
    DateTime? issueDate,
    DateTime? dueDate,
    double? subtotal,
    double? discountAmount,
    double? lateFeeAmount,
    double? taxAmount,
    double? totalAmount,
    double? paidAmount,
    double? balanceAmount,
    _i3.InvoiceStatus? status,
    Object? pdfUrl = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Invoice(
      id: id ?? this.id,
      studentMembershipId: studentMembershipId ?? this.studentMembershipId,
      studentMembership: studentMembership is _i2.StudentMembership?
          ? studentMembership
          : this.studentMembership?.copyWith(),
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      billingPeriodStart: billingPeriodStart ?? this.billingPeriodStart,
      billingPeriodEnd: billingPeriodEnd ?? this.billingPeriodEnd,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      subtotal: subtotal ?? this.subtotal,
      discountAmount: discountAmount ?? this.discountAmount,
      lateFeeAmount: lateFeeAmount ?? this.lateFeeAmount,
      taxAmount: taxAmount ?? this.taxAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      balanceAmount: balanceAmount ?? this.balanceAmount,
      status: status ?? this.status,
      pdfUrl: pdfUrl is String? ? pdfUrl : this.pdfUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
