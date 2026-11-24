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
import '../entities/student.dart' as _i2;
import '../entities/fee_plan.dart' as _i3;
import '../enums/membership_status.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class StudentMembership
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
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

  static final t = StudentMembershipTable();

  static const db = StudentMembershipRepository._();

  @override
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

  @override
  _i1.Table<_i1.UuidValue> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentMembership',
      'id': id.toJson(),
      'studentId': studentId.toJson(),
      if (student != null) 'student': student?.toJsonForProtocol(),
      'feePlanId': feePlanId.toJson(),
      if (feePlan != null) 'feePlan': feePlan?.toJsonForProtocol(),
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

  static StudentMembershipInclude include({
    _i2.StudentInclude? student,
    _i3.FeePlanInclude? feePlan,
  }) {
    return StudentMembershipInclude._(
      student: student,
      feePlan: feePlan,
    );
  }

  static StudentMembershipIncludeList includeList({
    _i1.WhereExpressionBuilder<StudentMembershipTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentMembershipTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentMembershipTable>? orderByList,
    StudentMembershipInclude? include,
  }) {
    return StudentMembershipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentMembership.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StudentMembership.t),
      include: include,
    );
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

class StudentMembershipUpdateTable
    extends _i1.UpdateTable<StudentMembershipTable> {
  StudentMembershipUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> studentId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.studentId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> feePlanId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.feePlanId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _i1.ColumnValue(
        table.startDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> endDate(DateTime value) =>
      _i1.ColumnValue(
        table.endDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> nextBillingDate(DateTime value) =>
      _i1.ColumnValue(
        table.nextBillingDate,
        value,
      );

  _i1.ColumnValue<double, double> agreedAmount(double value) => _i1.ColumnValue(
    table.agreedAmount,
    value,
  );

  _i1.ColumnValue<double, double> discountAmount(double value) =>
      _i1.ColumnValue(
        table.discountAmount,
        value,
      );

  _i1.ColumnValue<String, String> discountReason(String? value) =>
      _i1.ColumnValue(
        table.discountReason,
        value,
      );

  _i1.ColumnValue<_i4.MembershipStatus, _i4.MembershipStatus> status(
    _i4.MembershipStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<bool, bool> autoRenew(bool value) => _i1.ColumnValue(
    table.autoRenew,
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

class StudentMembershipTable extends _i1.Table<_i1.UuidValue> {
  StudentMembershipTable({super.tableRelation})
    : super(tableName: 'student_memberships') {
    updateTable = StudentMembershipUpdateTable(this);
    studentId = _i1.ColumnUuid(
      'studentId',
      this,
    );
    feePlanId = _i1.ColumnUuid(
      'feePlanId',
      this,
    );
    startDate = _i1.ColumnDateTime(
      'startDate',
      this,
    );
    endDate = _i1.ColumnDateTime(
      'endDate',
      this,
    );
    nextBillingDate = _i1.ColumnDateTime(
      'nextBillingDate',
      this,
    );
    agreedAmount = _i1.ColumnDouble(
      'agreedAmount',
      this,
    );
    discountAmount = _i1.ColumnDouble(
      'discountAmount',
      this,
      hasDefault: true,
    );
    discountReason = _i1.ColumnString(
      'discountReason',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    autoRenew = _i1.ColumnBool(
      'autoRenew',
      this,
      hasDefault: true,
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

  late final StudentMembershipUpdateTable updateTable;

  late final _i1.ColumnUuid studentId;

  _i2.StudentTable? _student;

  late final _i1.ColumnUuid feePlanId;

  _i3.FeePlanTable? _feePlan;

  late final _i1.ColumnDateTime startDate;

  late final _i1.ColumnDateTime endDate;

  late final _i1.ColumnDateTime nextBillingDate;

  late final _i1.ColumnDouble agreedAmount;

  late final _i1.ColumnDouble discountAmount;

  late final _i1.ColumnString discountReason;

  late final _i1.ColumnEnum<_i4.MembershipStatus> status;

  late final _i1.ColumnBool autoRenew;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.StudentTable get student {
    if (_student != null) return _student!;
    _student = _i1.createRelationTable(
      relationFieldName: 'student',
      field: StudentMembership.t.studentId,
      foreignField: _i2.Student.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.StudentTable(tableRelation: foreignTableRelation),
    );
    return _student!;
  }

  _i3.FeePlanTable get feePlan {
    if (_feePlan != null) return _feePlan!;
    _feePlan = _i1.createRelationTable(
      relationFieldName: 'feePlan',
      field: StudentMembership.t.feePlanId,
      foreignField: _i3.FeePlan.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.FeePlanTable(tableRelation: foreignTableRelation),
    );
    return _feePlan!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    studentId,
    feePlanId,
    startDate,
    endDate,
    nextBillingDate,
    agreedAmount,
    discountAmount,
    discountReason,
    status,
    autoRenew,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'student') {
      return student;
    }
    if (relationField == 'feePlan') {
      return feePlan;
    }
    return null;
  }
}

class StudentMembershipInclude extends _i1.IncludeObject {
  StudentMembershipInclude._({
    _i2.StudentInclude? student,
    _i3.FeePlanInclude? feePlan,
  }) {
    _student = student;
    _feePlan = feePlan;
  }

  _i2.StudentInclude? _student;

  _i3.FeePlanInclude? _feePlan;

  @override
  Map<String, _i1.Include?> get includes => {
    'student': _student,
    'feePlan': _feePlan,
  };

  @override
  _i1.Table<_i1.UuidValue> get table => StudentMembership.t;
}

class StudentMembershipIncludeList extends _i1.IncludeList {
  StudentMembershipIncludeList._({
    _i1.WhereExpressionBuilder<StudentMembershipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentMembership.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => StudentMembership.t;
}

class StudentMembershipRepository {
  const StudentMembershipRepository._();

  final attachRow = const StudentMembershipAttachRowRepository._();

  /// Returns a list of [StudentMembership]s matching the given query parameters.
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
  Future<List<StudentMembership>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentMembershipTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentMembershipTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentMembershipTable>? orderByList,
    _i1.Transaction? transaction,
    StudentMembershipInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentMembership>(
      where: where?.call(StudentMembership.t),
      orderBy: orderBy?.call(StudentMembership.t),
      orderByList: orderByList?.call(StudentMembership.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [StudentMembership] matching the given query parameters.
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
  Future<StudentMembership?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentMembershipTable>? where,
    int? offset,
    _i1.OrderByBuilder<StudentMembershipTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentMembershipTable>? orderByList,
    _i1.Transaction? transaction,
    StudentMembershipInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentMembership>(
      where: where?.call(StudentMembership.t),
      orderBy: orderBy?.call(StudentMembership.t),
      orderByList: orderByList?.call(StudentMembership.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentMembership] by its [id] or null if no such row exists.
  Future<StudentMembership?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    StudentMembershipInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentMembership>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentMembership]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentMembership]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<StudentMembership>> insert(
    _i1.DatabaseSession session,
    List<StudentMembership> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<StudentMembership>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [StudentMembership] and returns the inserted row.
  ///
  /// The returned [StudentMembership] will have its `id` field set.
  Future<StudentMembership> insertRow(
    _i1.DatabaseSession session,
    StudentMembership row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentMembership>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StudentMembership]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StudentMembership>> update(
    _i1.DatabaseSession session,
    List<StudentMembership> rows, {
    _i1.ColumnSelections<StudentMembershipTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StudentMembership>(
      rows,
      columns: columns?.call(StudentMembership.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentMembership]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentMembership> updateRow(
    _i1.DatabaseSession session,
    StudentMembership row, {
    _i1.ColumnSelections<StudentMembershipTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentMembership>(
      row,
      columns: columns?.call(StudentMembership.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentMembership] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentMembership?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<StudentMembershipUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentMembership>(
      id,
      columnValues: columnValues(StudentMembership.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentMembership]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StudentMembership>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<StudentMembershipUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<StudentMembershipTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentMembershipTable>? orderBy,
    _i1.OrderByListBuilder<StudentMembershipTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StudentMembership>(
      columnValues: columnValues(StudentMembership.t.updateTable),
      where: where(StudentMembership.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentMembership.t),
      orderByList: orderByList?.call(StudentMembership.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StudentMembership]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StudentMembership>> delete(
    _i1.DatabaseSession session,
    List<StudentMembership> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StudentMembership>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StudentMembership].
  Future<StudentMembership> deleteRow(
    _i1.DatabaseSession session,
    StudentMembership row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentMembership>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StudentMembership>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentMembershipTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StudentMembership>(
      where: where(StudentMembership.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentMembershipTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StudentMembership>(
      where: where?.call(StudentMembership.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentMembership] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentMembershipTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentMembership>(
      where: where(StudentMembership.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StudentMembershipAttachRowRepository {
  const StudentMembershipAttachRowRepository._();

  /// Creates a relation between the given [StudentMembership] and [Student]
  /// by setting the [StudentMembership]'s foreign key `studentId` to refer to the [Student].
  Future<void> student(
    _i1.DatabaseSession session,
    StudentMembership studentMembership,
    _i2.Student student, {
    _i1.Transaction? transaction,
  }) async {
    if (studentMembership.id == null) {
      throw ArgumentError.notNull('studentMembership.id');
    }
    if (student.id == null) {
      throw ArgumentError.notNull('student.id');
    }

    var $studentMembership = studentMembership.copyWith(studentId: student.id);
    await session.db.updateRow<StudentMembership>(
      $studentMembership,
      columns: [StudentMembership.t.studentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StudentMembership] and [FeePlan]
  /// by setting the [StudentMembership]'s foreign key `feePlanId` to refer to the [FeePlan].
  Future<void> feePlan(
    _i1.DatabaseSession session,
    StudentMembership studentMembership,
    _i3.FeePlan feePlan, {
    _i1.Transaction? transaction,
  }) async {
    if (studentMembership.id == null) {
      throw ArgumentError.notNull('studentMembership.id');
    }
    if (feePlan.id == null) {
      throw ArgumentError.notNull('feePlan.id');
    }

    var $studentMembership = studentMembership.copyWith(feePlanId: feePlan.id);
    await session.db.updateRow<StudentMembership>(
      $studentMembership,
      columns: [StudentMembership.t.feePlanId],
      transaction: transaction,
    );
  }
}
