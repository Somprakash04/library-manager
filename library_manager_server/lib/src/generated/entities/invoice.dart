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
import '../entities/student_membership.dart' as _i2;
import '../enums/invoice_status.dart' as _i3;
import 'package:library_manager_server/src/generated/protocol.dart' as _i4;

abstract class Invoice
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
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

  static final t = InvoiceTable();

  static const db = InvoiceRepository._();

  @override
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

  @override
  _i1.Table<_i1.UuidValue> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Invoice',
      'id': id.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      if (studentMembership != null)
        'studentMembership': studentMembership?.toJsonForProtocol(),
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

  static InvoiceInclude include({
    _i2.StudentMembershipInclude? studentMembership,
  }) {
    return InvoiceInclude._(studentMembership: studentMembership);
  }

  static InvoiceIncludeList includeList({
    _i1.WhereExpressionBuilder<InvoiceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvoiceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvoiceTable>? orderByList,
    InvoiceInclude? include,
  }) {
    return InvoiceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Invoice.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Invoice.t),
      include: include,
    );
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

class InvoiceUpdateTable extends _i1.UpdateTable<InvoiceTable> {
  InvoiceUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> studentMembershipId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.studentMembershipId,
    value,
  );

  _i1.ColumnValue<String, String> invoiceNumber(String value) =>
      _i1.ColumnValue(
        table.invoiceNumber,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> billingPeriodStart(DateTime value) =>
      _i1.ColumnValue(
        table.billingPeriodStart,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> billingPeriodEnd(DateTime value) =>
      _i1.ColumnValue(
        table.billingPeriodEnd,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> issueDate(DateTime value) =>
      _i1.ColumnValue(
        table.issueDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> dueDate(DateTime value) =>
      _i1.ColumnValue(
        table.dueDate,
        value,
      );

  _i1.ColumnValue<double, double> subtotal(double value) => _i1.ColumnValue(
    table.subtotal,
    value,
  );

  _i1.ColumnValue<double, double> discountAmount(double value) =>
      _i1.ColumnValue(
        table.discountAmount,
        value,
      );

  _i1.ColumnValue<double, double> lateFeeAmount(double value) =>
      _i1.ColumnValue(
        table.lateFeeAmount,
        value,
      );

  _i1.ColumnValue<double, double> taxAmount(double value) => _i1.ColumnValue(
    table.taxAmount,
    value,
  );

  _i1.ColumnValue<double, double> totalAmount(double value) => _i1.ColumnValue(
    table.totalAmount,
    value,
  );

  _i1.ColumnValue<double, double> paidAmount(double value) => _i1.ColumnValue(
    table.paidAmount,
    value,
  );

  _i1.ColumnValue<double, double> balanceAmount(double value) =>
      _i1.ColumnValue(
        table.balanceAmount,
        value,
      );

  _i1.ColumnValue<_i3.InvoiceStatus, _i3.InvoiceStatus> status(
    _i3.InvoiceStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> pdfUrl(String? value) => _i1.ColumnValue(
    table.pdfUrl,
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

class InvoiceTable extends _i1.Table<_i1.UuidValue> {
  InvoiceTable({super.tableRelation}) : super(tableName: 'invoices') {
    updateTable = InvoiceUpdateTable(this);
    studentMembershipId = _i1.ColumnUuid(
      'studentMembershipId',
      this,
    );
    invoiceNumber = _i1.ColumnString(
      'invoiceNumber',
      this,
    );
    billingPeriodStart = _i1.ColumnDateTime(
      'billingPeriodStart',
      this,
    );
    billingPeriodEnd = _i1.ColumnDateTime(
      'billingPeriodEnd',
      this,
    );
    issueDate = _i1.ColumnDateTime(
      'issueDate',
      this,
    );
    dueDate = _i1.ColumnDateTime(
      'dueDate',
      this,
    );
    subtotal = _i1.ColumnDouble(
      'subtotal',
      this,
    );
    discountAmount = _i1.ColumnDouble(
      'discountAmount',
      this,
      hasDefault: true,
    );
    lateFeeAmount = _i1.ColumnDouble(
      'lateFeeAmount',
      this,
      hasDefault: true,
    );
    taxAmount = _i1.ColumnDouble(
      'taxAmount',
      this,
      hasDefault: true,
    );
    totalAmount = _i1.ColumnDouble(
      'totalAmount',
      this,
    );
    paidAmount = _i1.ColumnDouble(
      'paidAmount',
      this,
      hasDefault: true,
    );
    balanceAmount = _i1.ColumnDouble(
      'balanceAmount',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    pdfUrl = _i1.ColumnString(
      'pdfUrl',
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

  late final InvoiceUpdateTable updateTable;

  late final _i1.ColumnUuid studentMembershipId;

  _i2.StudentMembershipTable? _studentMembership;

  late final _i1.ColumnString invoiceNumber;

  late final _i1.ColumnDateTime billingPeriodStart;

  late final _i1.ColumnDateTime billingPeriodEnd;

  late final _i1.ColumnDateTime issueDate;

  late final _i1.ColumnDateTime dueDate;

  late final _i1.ColumnDouble subtotal;

  late final _i1.ColumnDouble discountAmount;

  late final _i1.ColumnDouble lateFeeAmount;

  late final _i1.ColumnDouble taxAmount;

  late final _i1.ColumnDouble totalAmount;

  late final _i1.ColumnDouble paidAmount;

  late final _i1.ColumnDouble balanceAmount;

  late final _i1.ColumnEnum<_i3.InvoiceStatus> status;

  late final _i1.ColumnString pdfUrl;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.StudentMembershipTable get studentMembership {
    if (_studentMembership != null) return _studentMembership!;
    _studentMembership = _i1.createRelationTable(
      relationFieldName: 'studentMembership',
      field: Invoice.t.studentMembershipId,
      foreignField: _i2.StudentMembership.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.StudentMembershipTable(tableRelation: foreignTableRelation),
    );
    return _studentMembership!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    studentMembershipId,
    invoiceNumber,
    billingPeriodStart,
    billingPeriodEnd,
    issueDate,
    dueDate,
    subtotal,
    discountAmount,
    lateFeeAmount,
    taxAmount,
    totalAmount,
    paidAmount,
    balanceAmount,
    status,
    pdfUrl,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'studentMembership') {
      return studentMembership;
    }
    return null;
  }
}

class InvoiceInclude extends _i1.IncludeObject {
  InvoiceInclude._({_i2.StudentMembershipInclude? studentMembership}) {
    _studentMembership = studentMembership;
  }

  _i2.StudentMembershipInclude? _studentMembership;

  @override
  Map<String, _i1.Include?> get includes => {
    'studentMembership': _studentMembership,
  };

  @override
  _i1.Table<_i1.UuidValue> get table => Invoice.t;
}

class InvoiceIncludeList extends _i1.IncludeList {
  InvoiceIncludeList._({
    _i1.WhereExpressionBuilder<InvoiceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Invoice.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Invoice.t;
}

class InvoiceRepository {
  const InvoiceRepository._();

  final attachRow = const InvoiceAttachRowRepository._();

  /// Returns a list of [Invoice]s matching the given query parameters.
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
  Future<List<Invoice>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InvoiceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvoiceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvoiceTable>? orderByList,
    _i1.Transaction? transaction,
    InvoiceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Invoice>(
      where: where?.call(Invoice.t),
      orderBy: orderBy?.call(Invoice.t),
      orderByList: orderByList?.call(Invoice.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Invoice] matching the given query parameters.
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
  Future<Invoice?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InvoiceTable>? where,
    int? offset,
    _i1.OrderByBuilder<InvoiceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InvoiceTable>? orderByList,
    _i1.Transaction? transaction,
    InvoiceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Invoice>(
      where: where?.call(Invoice.t),
      orderBy: orderBy?.call(Invoice.t),
      orderByList: orderByList?.call(Invoice.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Invoice] by its [id] or null if no such row exists.
  Future<Invoice?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    InvoiceInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Invoice>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Invoice]s in the list and returns the inserted rows.
  ///
  /// The returned [Invoice]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Invoice>> insert(
    _i1.DatabaseSession session,
    List<Invoice> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Invoice>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Invoice] and returns the inserted row.
  ///
  /// The returned [Invoice] will have its `id` field set.
  Future<Invoice> insertRow(
    _i1.DatabaseSession session,
    Invoice row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Invoice>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Invoice]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Invoice>> update(
    _i1.DatabaseSession session,
    List<Invoice> rows, {
    _i1.ColumnSelections<InvoiceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Invoice>(
      rows,
      columns: columns?.call(Invoice.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Invoice]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Invoice> updateRow(
    _i1.DatabaseSession session,
    Invoice row, {
    _i1.ColumnSelections<InvoiceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Invoice>(
      row,
      columns: columns?.call(Invoice.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Invoice] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Invoice?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<InvoiceUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Invoice>(
      id,
      columnValues: columnValues(Invoice.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Invoice]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Invoice>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<InvoiceUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<InvoiceTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InvoiceTable>? orderBy,
    _i1.OrderByListBuilder<InvoiceTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Invoice>(
      columnValues: columnValues(Invoice.t.updateTable),
      where: where(Invoice.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Invoice.t),
      orderByList: orderByList?.call(Invoice.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Invoice]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Invoice>> delete(
    _i1.DatabaseSession session,
    List<Invoice> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Invoice>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Invoice].
  Future<Invoice> deleteRow(
    _i1.DatabaseSession session,
    Invoice row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Invoice>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Invoice>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InvoiceTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Invoice>(
      where: where(Invoice.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InvoiceTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Invoice>(
      where: where?.call(Invoice.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Invoice] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InvoiceTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Invoice>(
      where: where(Invoice.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InvoiceAttachRowRepository {
  const InvoiceAttachRowRepository._();

  /// Creates a relation between the given [Invoice] and [StudentMembership]
  /// by setting the [Invoice]'s foreign key `studentMembershipId` to refer to the [StudentMembership].
  Future<void> studentMembership(
    _i1.DatabaseSession session,
    Invoice invoice,
    _i2.StudentMembership studentMembership, {
    _i1.Transaction? transaction,
  }) async {
    if (invoice.id == null) {
      throw ArgumentError.notNull('invoice.id');
    }
    if (studentMembership.id == null) {
      throw ArgumentError.notNull('studentMembership.id');
    }

    var $invoice = invoice.copyWith(studentMembershipId: studentMembership.id);
    await session.db.updateRow<Invoice>(
      $invoice,
      columns: [Invoice.t.studentMembershipId],
      transaction: transaction,
    );
  }
}
