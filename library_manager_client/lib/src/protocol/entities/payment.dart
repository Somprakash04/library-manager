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
import '../entities/invoice.dart' as _i2;
import '../enums/payment_method.dart' as _i3;
import '../enums/payment_status.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class Payment implements _i1.SerializableModel {
  Payment._({
    _i1.UuidValue? id,
    required this.invoiceId,
    this.invoice,
    required this.receiptNumber,
    required this.amount,
    required this.paymentMethod,
    this.transactionReferenceId,
    this.razorpayOrderId,
    this.razorpayPaymentId,
    this.razorpaySignature,
    required this.status,
    required this.paymentDate,
    this.notes,
    this.collectedByManagerId,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj();

  factory Payment({
    _i1.UuidValue? id,
    required _i1.UuidValue invoiceId,
    _i2.Invoice? invoice,
    required String receiptNumber,
    required double amount,
    required _i3.PaymentMethod paymentMethod,
    String? transactionReferenceId,
    String? razorpayOrderId,
    String? razorpayPaymentId,
    String? razorpaySignature,
    required _i4.PaymentStatus status,
    required DateTime paymentDate,
    String? notes,
    _i1.UuidValue? collectedByManagerId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PaymentImpl;

  factory Payment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Payment(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      invoiceId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['invoiceId'],
      ),
      invoice: jsonSerialization['invoice'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Invoice>(
              jsonSerialization['invoice'],
            ),
      receiptNumber: jsonSerialization['receiptNumber'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      paymentMethod: _i3.PaymentMethod.fromJson(
        (jsonSerialization['paymentMethod'] as String),
      ),
      transactionReferenceId:
          jsonSerialization['transactionReferenceId'] as String?,
      razorpayOrderId: jsonSerialization['razorpayOrderId'] as String?,
      razorpayPaymentId: jsonSerialization['razorpayPaymentId'] as String?,
      razorpaySignature: jsonSerialization['razorpaySignature'] as String?,
      status: _i4.PaymentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      paymentDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['paymentDate'],
      ),
      notes: jsonSerialization['notes'] as String?,
      collectedByManagerId: jsonSerialization['collectedByManagerId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['collectedByManagerId'],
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

  _i1.UuidValue invoiceId;

  _i2.Invoice? invoice;

  String receiptNumber;

  double amount;

  _i3.PaymentMethod paymentMethod;

  String? transactionReferenceId;

  String? razorpayOrderId;

  String? razorpayPaymentId;

  String? razorpaySignature;

  _i4.PaymentStatus status;

  DateTime paymentDate;

  String? notes;

  _i1.UuidValue? collectedByManagerId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Payment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Payment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? invoiceId,
    _i2.Invoice? invoice,
    String? receiptNumber,
    double? amount,
    _i3.PaymentMethod? paymentMethod,
    String? transactionReferenceId,
    String? razorpayOrderId,
    String? razorpayPaymentId,
    String? razorpaySignature,
    _i4.PaymentStatus? status,
    DateTime? paymentDate,
    String? notes,
    _i1.UuidValue? collectedByManagerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Payment',
      'id': id.toJson(),
      'invoiceId': invoiceId.toJson(),
      if (invoice != null) 'invoice': invoice?.toJson(),
      'receiptNumber': receiptNumber,
      'amount': amount,
      'paymentMethod': paymentMethod.toJson(),
      if (transactionReferenceId != null)
        'transactionReferenceId': transactionReferenceId,
      if (razorpayOrderId != null) 'razorpayOrderId': razorpayOrderId,
      if (razorpayPaymentId != null) 'razorpayPaymentId': razorpayPaymentId,
      if (razorpaySignature != null) 'razorpaySignature': razorpaySignature,
      'status': status.toJson(),
      'paymentDate': paymentDate.toJson(),
      if (notes != null) 'notes': notes,
      if (collectedByManagerId != null)
        'collectedByManagerId': collectedByManagerId?.toJson(),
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

class _PaymentImpl extends Payment {
  _PaymentImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue invoiceId,
    _i2.Invoice? invoice,
    required String receiptNumber,
    required double amount,
    required _i3.PaymentMethod paymentMethod,
    String? transactionReferenceId,
    String? razorpayOrderId,
    String? razorpayPaymentId,
    String? razorpaySignature,
    required _i4.PaymentStatus status,
    required DateTime paymentDate,
    String? notes,
    _i1.UuidValue? collectedByManagerId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         invoiceId: invoiceId,
         invoice: invoice,
         receiptNumber: receiptNumber,
         amount: amount,
         paymentMethod: paymentMethod,
         transactionReferenceId: transactionReferenceId,
         razorpayOrderId: razorpayOrderId,
         razorpayPaymentId: razorpayPaymentId,
         razorpaySignature: razorpaySignature,
         status: status,
         paymentDate: paymentDate,
         notes: notes,
         collectedByManagerId: collectedByManagerId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Payment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Payment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? invoiceId,
    Object? invoice = _Undefined,
    String? receiptNumber,
    double? amount,
    _i3.PaymentMethod? paymentMethod,
    Object? transactionReferenceId = _Undefined,
    Object? razorpayOrderId = _Undefined,
    Object? razorpayPaymentId = _Undefined,
    Object? razorpaySignature = _Undefined,
    _i4.PaymentStatus? status,
    DateTime? paymentDate,
    Object? notes = _Undefined,
    Object? collectedByManagerId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Payment(
      id: id ?? this.id,
      invoiceId: invoiceId ?? this.invoiceId,
      invoice: invoice is _i2.Invoice? ? invoice : this.invoice?.copyWith(),
      receiptNumber: receiptNumber ?? this.receiptNumber,
      amount: amount ?? this.amount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      transactionReferenceId: transactionReferenceId is String?
          ? transactionReferenceId
          : this.transactionReferenceId,
      razorpayOrderId: razorpayOrderId is String?
          ? razorpayOrderId
          : this.razorpayOrderId,
      razorpayPaymentId: razorpayPaymentId is String?
          ? razorpayPaymentId
          : this.razorpayPaymentId,
      razorpaySignature: razorpaySignature is String?
          ? razorpaySignature
          : this.razorpaySignature,
      status: status ?? this.status,
      paymentDate: paymentDate ?? this.paymentDate,
      notes: notes is String? ? notes : this.notes,
      collectedByManagerId: collectedByManagerId is _i1.UuidValue?
          ? collectedByManagerId
          : this.collectedByManagerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
