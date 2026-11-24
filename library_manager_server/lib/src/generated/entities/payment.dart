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
// ignore_for_file: unnecessary_null_comparison

import 'package:serverpod/serverpod.dart' as _i1;
import '../entities/invoice.dart' as _i2;
import '../enums/payment_method.dart' as _i3;
import '../enums/payment_status.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class Payment
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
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

  static final t = PaymentTable();

  static const db = PaymentRepository._();

  @override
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

  @override
  _i1.Table<_i1.UuidValue> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Payment',
      'id': id.toJson(),
      'invoiceId': invoiceId.toJson(),
      if (invoice != null) 'invoice': invoice?.toJsonForProtocol(),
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

  static PaymentInclude include({_i2.InvoiceInclude? invoice}) {
    return PaymentInclude._(invoice: invoice);
  }

  static PaymentIncludeList includeList({
    _i1.WhereExpressionBuilder<PaymentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PaymentTable>? orderByList,
    PaymentInclude? include,
  }) {
    return PaymentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Payment.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Payment.t),
      include: include,
    );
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

class PaymentUpdateTable extends _i1.UpdateTable<PaymentTable> {
  PaymentUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> invoiceId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.invoiceId,
    value,
  );

  _i1.ColumnValue<String, String> receiptNumber(String value) =>
      _i1.ColumnValue(
        table.receiptNumber,
        value,
      );

  _i1.ColumnValue<double, double> amount(double value) => _i1.ColumnValue(
    table.amount,
    value,
  );

  _i1.ColumnValue<_i3.PaymentMethod, _i3.PaymentMethod> paymentMethod(
    _i3.PaymentMethod value,
  ) => _i1.ColumnValue(
    table.paymentMethod,
    value,
  );

  _i1.ColumnValue<String, String> transactionReferenceId(String? value) =>
      _i1.ColumnValue(
        table.transactionReferenceId,
        value,
      );

  _i1.ColumnValue<String, String> razorpayOrderId(String? value) =>
      _i1.ColumnValue(
        table.razorpayOrderId,
        value,
      );

  _i1.ColumnValue<String, String> razorpayPaymentId(String? value) =>
      _i1.ColumnValue(
        table.razorpayPaymentId,
        value,
      );

  _i1.ColumnValue<String, String> razorpaySignature(String? value) =>
      _i1.ColumnValue(
        table.razorpaySignature,
        value,
      );

  _i1.ColumnValue<_i4.PaymentStatus, _i4.PaymentStatus> status(
    _i4.PaymentStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> paymentDate(DateTime value) =>
      _i1.ColumnValue(
        table.paymentDate,
        value,
      );

  _i1.ColumnValue<String, String> notes(String? value) => _i1.ColumnValue(
    table.notes,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> collectedByManagerId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.collectedByManagerId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PaymentTable extends _i1.Table<_i1.UuidValue> {
  PaymentTable({super.tableRelation}) : super(tableName: 'payments') {
    updateTable = PaymentUpdateTable(this);
    invoiceId = _i1.ColumnUuid(
      'invoiceId',
      this,
    );
    receiptNumber = _i1.ColumnString(
      'receiptNumber',
      this,
    );
    amount = _i1.ColumnDouble(
      'amount',
      this,
    );
    paymentMethod = _i1.ColumnEnum(
      'paymentMethod',
      this,
      _i1.EnumSerialization.byName,
    );
    transactionReferenceId = _i1.ColumnString(
      'transactionReferenceId',
      this,
    );
    razorpayOrderId = _i1.ColumnString(
      'razorpayOrderId',
      this,
    );
    razorpayPaymentId = _i1.ColumnString(
      'razorpayPaymentId',
      this,
    );
    razorpaySignature = _i1.ColumnString(
      'razorpaySignature',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    paymentDate = _i1.ColumnDateTime(
      'paymentDate',
      this,
    );
    notes = _i1.ColumnString(
      'notes',
      this,
    );
    collectedByManagerId = _i1.ColumnUuid(
      'collectedByManagerId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final PaymentUpdateTable updateTable;

  late final _i1.ColumnUuid invoiceId;

  _i2.InvoiceTable? _invoice;

  late final _i1.ColumnString receiptNumber;

  late final _i1.ColumnDouble amount;

  late final _i1.ColumnEnum<_i3.PaymentMethod> paymentMethod;

  late final _i1.ColumnString transactionReferenceId;

  late final _i1.ColumnString razorpayOrderId;

  late final _i1.ColumnString razorpayPaymentId;

  late final _i1.ColumnString razorpaySignature;

  late final _i1.ColumnEnum<_i4.PaymentStatus> status;

  late final _i1.ColumnDateTime paymentDate;

  late final _i1.ColumnString notes;

  late final _i1.ColumnUuid collectedByManagerId;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.InvoiceTable get invoice {
    if (_invoice != null) return _invoice!;
    _invoice = _i1.createRelationTable(
      relationFieldName: 'invoice',
      field: Payment.t.invoiceId,
      foreignField: _i2.Invoice.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.InvoiceTable(tableRelation: foreignTableRelation),
    );
    return _invoice!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    invoiceId,
    receiptNumber,
    amount,
    paymentMethod,
    transactionReferenceId,
    razorpayOrderId,
    razorpayPaymentId,
    razorpaySignature,
    status,
    paymentDate,
    notes,
    collectedByManagerId,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'invoice') {
      return invoice;
    }
    return null;
  }
}

class PaymentInclude extends _i1.IncludeObject {
  PaymentInclude._({_i2.InvoiceInclude? invoice}) {
    _invoice = invoice;
  }

  _i2.InvoiceInclude? _invoice;

  @override
  Map<String, _i1.Include?> get includes => {'invoice': _invoice};

  @override
  _i1.Table<_i1.UuidValue> get table => Payment.t;
}

class PaymentIncludeList extends _i1.IncludeList {
  PaymentIncludeList._({
    _i1.WhereExpressionBuilder<PaymentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Payment.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Payment.t;
}

class PaymentRepository {
  const PaymentRepository._();

  final attachRow = const PaymentAttachRowRepository._();

  /// Returns a list of [Payment]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Payment>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PaymentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PaymentTable>? orderByList,
    _i1.Transaction? transaction,
    PaymentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Payment>(
      where: where?.call(Payment.t),
      orderBy: orderBy?.call(Payment.t),
      orderByList: orderByList?.call(Payment.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Payment] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Payment?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PaymentTable>? where,
    int? offset,
    _i1.OrderByBuilder<PaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PaymentTable>? orderByList,
    _i1.Transaction? transaction,
    PaymentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Payment>(
      where: where?.call(Payment.t),
      orderBy: orderBy?.call(Payment.t),
      orderByList: orderByList?.call(Payment.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Payment] by its [id] or null if no such row exists.
  Future<Payment?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    PaymentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Payment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Payment]s in the list and returns the inserted rows.
  ///
  /// The returned [Payment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Payment>> insert(
    _i1.DatabaseSession session,
    List<Payment> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Payment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Payment] and returns the inserted row.
  ///
  /// The returned [Payment] will have its `id` field set.
  Future<Payment> insertRow(
    _i1.DatabaseSession session,
    Payment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Payment>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Payment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Payment>> update(
    _i1.DatabaseSession session,
    List<Payment> rows, {
    _i1.ColumnSelections<PaymentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Payment>(
      rows,
      columns: columns?.call(Payment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Payment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Payment> updateRow(
    _i1.DatabaseSession session,
    Payment row, {
    _i1.ColumnSelections<PaymentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Payment>(
      row,
      columns: columns?.call(Payment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Payment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Payment?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<PaymentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Payment>(
      id,
      columnValues: columnValues(Payment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Payment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Payment>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<PaymentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<PaymentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PaymentTable>? orderBy,
    _i1.OrderByListBuilder<PaymentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Payment>(
      columnValues: columnValues(Payment.t.updateTable),
      where: where(Payment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Payment.t),
      orderByList: orderByList?.call(Payment.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Payment]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Payment>> delete(
    _i1.DatabaseSession session,
    List<Payment> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Payment>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Payment].
  Future<Payment> deleteRow(
    _i1.DatabaseSession session,
    Payment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Payment>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Payment>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PaymentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Payment>(
      where: where(Payment.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PaymentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Payment>(
      where: where?.call(Payment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Payment] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PaymentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Payment>(
      where: where(Payment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class PaymentAttachRowRepository {
  const PaymentAttachRowRepository._();

  /// Creates a relation between the given [Payment] and [Invoice]
  /// by setting the [Payment]'s foreign key `invoiceId` to refer to the [Invoice].
  Future<void> invoice(
    _i1.DatabaseSession session,
    Payment payment,
    _i2.Invoice invoice, {
    _i1.Transaction? transaction,
  }) async {
    if (payment.id == null) {
      throw ArgumentError.notNull('payment.id');
    }
    if (invoice.id == null) {
      throw ArgumentError.notNull('invoice.id');
    }

    var $payment = payment.copyWith(invoiceId: invoice.id);
    await session.db.updateRow<Payment>(
      $payment,
      columns: [Payment.t.invoiceId],
      transaction: transaction,
    );
  }
}
