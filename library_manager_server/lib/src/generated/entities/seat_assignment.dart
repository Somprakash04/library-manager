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
import '../entities/seat.dart' as _i2;
import '../entities/student_membership.dart' as _i3;
import '../enums/shift_timing.dart' as _i4;
import '../enums/seat_assignment_status.dart' as _i5;
import 'package:library_manager_server/src/generated/protocol.dart' as _i6;

abstract class SeatAssignment
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  SeatAssignment._({
    _i1.UuidValue? id,
    required this.seatId,
    this.seat,
    required this.studentMembershipId,
    this.studentMembership,
    required this.assignedFrom,
    this.assignedUntil,
    required this.shiftTiming,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj();

  factory SeatAssignment({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentMembershipId,
    _i3.StudentMembership? studentMembership,
    required DateTime assignedFrom,
    DateTime? assignedUntil,
    required _i4.ShiftTiming shiftTiming,
    required _i5.SeatAssignmentStatus status,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatAssignmentImpl;

  factory SeatAssignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatAssignment(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      seat: jsonSerialization['seat'] == null
          ? null
          : _i6.Protocol().deserialize<_i2.Seat>(jsonSerialization['seat']),
      studentMembershipId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentMembershipId'],
      ),
      studentMembership: jsonSerialization['studentMembership'] == null
          ? null
          : _i6.Protocol().deserialize<_i3.StudentMembership>(
              jsonSerialization['studentMembership'],
            ),
      assignedFrom: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['assignedFrom'],
      ),
      assignedUntil: jsonSerialization['assignedUntil'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['assignedUntil'],
            ),
      shiftTiming: _i4.ShiftTiming.fromJson(
        (jsonSerialization['shiftTiming'] as String),
      ),
      status: _i5.SeatAssignmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = SeatAssignmentTable();

  static const db = SeatAssignmentRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue seatId;

  _i2.Seat? seat;

  _i1.UuidValue studentMembershipId;

  _i3.StudentMembership? studentMembership;

  DateTime assignedFrom;

  DateTime? assignedUntil;

  _i4.ShiftTiming shiftTiming;

  _i5.SeatAssignmentStatus status;

  String? notes;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [SeatAssignment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatAssignment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    _i2.Seat? seat,
    _i1.UuidValue? studentMembershipId,
    _i3.StudentMembership? studentMembership,
    DateTime? assignedFrom,
    DateTime? assignedUntil,
    _i4.ShiftTiming? shiftTiming,
    _i5.SeatAssignmentStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatAssignment',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJson(),
      'studentMembershipId': studentMembershipId.toJson(),
      if (studentMembership != null)
        'studentMembership': studentMembership?.toJson(),
      'assignedFrom': assignedFrom.toJson(),
      if (assignedUntil != null) 'assignedUntil': assignedUntil?.toJson(),
      'shiftTiming': shiftTiming.toJson(),
      'status': status.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatAssignment',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJsonForProtocol(),
      'studentMembershipId': studentMembershipId.toJson(),
      if (studentMembership != null)
        'studentMembership': studentMembership?.toJsonForProtocol(),
      'assignedFrom': assignedFrom.toJson(),
      if (assignedUntil != null) 'assignedUntil': assignedUntil?.toJson(),
      'shiftTiming': shiftTiming.toJson(),
      'status': status.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SeatAssignmentInclude include({
    _i2.SeatInclude? seat,
    _i3.StudentMembershipInclude? studentMembership,
  }) {
    return SeatAssignmentInclude._(
      seat: seat,
      studentMembership: studentMembership,
    );
  }

  static SeatAssignmentIncludeList includeList({
    _i1.WhereExpressionBuilder<SeatAssignmentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatAssignmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatAssignmentTable>? orderByList,
    SeatAssignmentInclude? include,
  }) {
    return SeatAssignmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SeatAssignment.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SeatAssignment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatAssignmentImpl extends SeatAssignment {
  _SeatAssignmentImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentMembershipId,
    _i3.StudentMembership? studentMembership,
    required DateTime assignedFrom,
    DateTime? assignedUntil,
    required _i4.ShiftTiming shiftTiming,
    required _i5.SeatAssignmentStatus status,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         seatId: seatId,
         seat: seat,
         studentMembershipId: studentMembershipId,
         studentMembership: studentMembership,
         assignedFrom: assignedFrom,
         assignedUntil: assignedUntil,
         shiftTiming: shiftTiming,
         status: status,
         notes: notes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SeatAssignment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatAssignment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    Object? seat = _Undefined,
    _i1.UuidValue? studentMembershipId,
    Object? studentMembership = _Undefined,
    DateTime? assignedFrom,
    Object? assignedUntil = _Undefined,
    _i4.ShiftTiming? shiftTiming,
    _i5.SeatAssignmentStatus? status,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SeatAssignment(
      id: id ?? this.id,
      seatId: seatId ?? this.seatId,
      seat: seat is _i2.Seat? ? seat : this.seat?.copyWith(),
      studentMembershipId: studentMembershipId ?? this.studentMembershipId,
      studentMembership: studentMembership is _i3.StudentMembership?
          ? studentMembership
          : this.studentMembership?.copyWith(),
      assignedFrom: assignedFrom ?? this.assignedFrom,
      assignedUntil: assignedUntil is DateTime?
          ? assignedUntil
          : this.assignedUntil,
      shiftTiming: shiftTiming ?? this.shiftTiming,
      status: status ?? this.status,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SeatAssignmentUpdateTable extends _i1.UpdateTable<SeatAssignmentTable> {
  SeatAssignmentUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> seatId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.seatId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> studentMembershipId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.studentMembershipId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> assignedFrom(DateTime value) =>
      _i1.ColumnValue(
        table.assignedFrom,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> assignedUntil(DateTime? value) =>
      _i1.ColumnValue(
        table.assignedUntil,
        value,
      );

  _i1.ColumnValue<_i4.ShiftTiming, _i4.ShiftTiming> shiftTiming(
    _i4.ShiftTiming value,
  ) => _i1.ColumnValue(
    table.shiftTiming,
    value,
  );

  _i1.ColumnValue<_i5.SeatAssignmentStatus, _i5.SeatAssignmentStatus> status(
    _i5.SeatAssignmentStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> notes(String? value) => _i1.ColumnValue(
    table.notes,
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

class SeatAssignmentTable extends _i1.Table<_i1.UuidValue> {
  SeatAssignmentTable({super.tableRelation})
    : super(tableName: 'seat_assignments') {
    updateTable = SeatAssignmentUpdateTable(this);
    seatId = _i1.ColumnUuid(
      'seatId',
      this,
    );
    studentMembershipId = _i1.ColumnUuid(
      'studentMembershipId',
      this,
    );
    assignedFrom = _i1.ColumnDateTime(
      'assignedFrom',
      this,
    );
    assignedUntil = _i1.ColumnDateTime(
      'assignedUntil',
      this,
    );
    shiftTiming = _i1.ColumnEnum(
      'shiftTiming',
      this,
      _i1.EnumSerialization.byName,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    notes = _i1.ColumnString(
      'notes',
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

  late final SeatAssignmentUpdateTable updateTable;

  late final _i1.ColumnUuid seatId;

  _i2.SeatTable? _seat;

  late final _i1.ColumnUuid studentMembershipId;

  _i3.StudentMembershipTable? _studentMembership;

  late final _i1.ColumnDateTime assignedFrom;

  late final _i1.ColumnDateTime assignedUntil;

  late final _i1.ColumnEnum<_i4.ShiftTiming> shiftTiming;

  late final _i1.ColumnEnum<_i5.SeatAssignmentStatus> status;

  late final _i1.ColumnString notes;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.SeatTable get seat {
    if (_seat != null) return _seat!;
    _seat = _i1.createRelationTable(
      relationFieldName: 'seat',
      field: SeatAssignment.t.seatId,
      foreignField: _i2.Seat.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SeatTable(tableRelation: foreignTableRelation),
    );
    return _seat!;
  }

  _i3.StudentMembershipTable get studentMembership {
    if (_studentMembership != null) return _studentMembership!;
    _studentMembership = _i1.createRelationTable(
      relationFieldName: 'studentMembership',
      field: SeatAssignment.t.studentMembershipId,
      foreignField: _i3.StudentMembership.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.StudentMembershipTable(tableRelation: foreignTableRelation),
    );
    return _studentMembership!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    seatId,
    studentMembershipId,
    assignedFrom,
    assignedUntil,
    shiftTiming,
    status,
    notes,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'seat') {
      return seat;
    }
    if (relationField == 'studentMembership') {
      return studentMembership;
    }
    return null;
  }
}

class SeatAssignmentInclude extends _i1.IncludeObject {
  SeatAssignmentInclude._({
    _i2.SeatInclude? seat,
    _i3.StudentMembershipInclude? studentMembership,
  }) {
    _seat = seat;
    _studentMembership = studentMembership;
  }

  _i2.SeatInclude? _seat;

  _i3.StudentMembershipInclude? _studentMembership;

  @override
  Map<String, _i1.Include?> get includes => {
    'seat': _seat,
    'studentMembership': _studentMembership,
  };

  @override
  _i1.Table<_i1.UuidValue> get table => SeatAssignment.t;
}

class SeatAssignmentIncludeList extends _i1.IncludeList {
  SeatAssignmentIncludeList._({
    _i1.WhereExpressionBuilder<SeatAssignmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SeatAssignment.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => SeatAssignment.t;
}

class SeatAssignmentRepository {
  const SeatAssignmentRepository._();

  final attachRow = const SeatAssignmentAttachRowRepository._();

  /// Returns a list of [SeatAssignment]s matching the given query parameters.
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
  Future<List<SeatAssignment>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatAssignmentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatAssignmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatAssignmentTable>? orderByList,
    _i1.Transaction? transaction,
    SeatAssignmentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SeatAssignment>(
      where: where?.call(SeatAssignment.t),
      orderBy: orderBy?.call(SeatAssignment.t),
      orderByList: orderByList?.call(SeatAssignment.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [SeatAssignment] matching the given query parameters.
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
  Future<SeatAssignment?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatAssignmentTable>? where,
    int? offset,
    _i1.OrderByBuilder<SeatAssignmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatAssignmentTable>? orderByList,
    _i1.Transaction? transaction,
    SeatAssignmentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SeatAssignment>(
      where: where?.call(SeatAssignment.t),
      orderBy: orderBy?.call(SeatAssignment.t),
      orderByList: orderByList?.call(SeatAssignment.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SeatAssignment] by its [id] or null if no such row exists.
  Future<SeatAssignment?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    SeatAssignmentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SeatAssignment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SeatAssignment]s in the list and returns the inserted rows.
  ///
  /// The returned [SeatAssignment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<SeatAssignment>> insert(
    _i1.DatabaseSession session,
    List<SeatAssignment> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<SeatAssignment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [SeatAssignment] and returns the inserted row.
  ///
  /// The returned [SeatAssignment] will have its `id` field set.
  Future<SeatAssignment> insertRow(
    _i1.DatabaseSession session,
    SeatAssignment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SeatAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SeatAssignment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SeatAssignment>> update(
    _i1.DatabaseSession session,
    List<SeatAssignment> rows, {
    _i1.ColumnSelections<SeatAssignmentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SeatAssignment>(
      rows,
      columns: columns?.call(SeatAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SeatAssignment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SeatAssignment> updateRow(
    _i1.DatabaseSession session,
    SeatAssignment row, {
    _i1.ColumnSelections<SeatAssignmentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SeatAssignment>(
      row,
      columns: columns?.call(SeatAssignment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SeatAssignment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SeatAssignment?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<SeatAssignmentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SeatAssignment>(
      id,
      columnValues: columnValues(SeatAssignment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SeatAssignment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SeatAssignment>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<SeatAssignmentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SeatAssignmentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatAssignmentTable>? orderBy,
    _i1.OrderByListBuilder<SeatAssignmentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SeatAssignment>(
      columnValues: columnValues(SeatAssignment.t.updateTable),
      where: where(SeatAssignment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SeatAssignment.t),
      orderByList: orderByList?.call(SeatAssignment.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SeatAssignment]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SeatAssignment>> delete(
    _i1.DatabaseSession session,
    List<SeatAssignment> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SeatAssignment>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SeatAssignment].
  Future<SeatAssignment> deleteRow(
    _i1.DatabaseSession session,
    SeatAssignment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SeatAssignment>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SeatAssignment>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatAssignmentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SeatAssignment>(
      where: where(SeatAssignment.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatAssignmentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SeatAssignment>(
      where: where?.call(SeatAssignment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SeatAssignment] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatAssignmentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SeatAssignment>(
      where: where(SeatAssignment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class SeatAssignmentAttachRowRepository {
  const SeatAssignmentAttachRowRepository._();

  /// Creates a relation between the given [SeatAssignment] and [Seat]
  /// by setting the [SeatAssignment]'s foreign key `seatId` to refer to the [Seat].
  Future<void> seat(
    _i1.DatabaseSession session,
    SeatAssignment seatAssignment,
    _i2.Seat seat, {
    _i1.Transaction? transaction,
  }) async {
    if (seatAssignment.id == null) {
      throw ArgumentError.notNull('seatAssignment.id');
    }
    if (seat.id == null) {
      throw ArgumentError.notNull('seat.id');
    }

    var $seatAssignment = seatAssignment.copyWith(seatId: seat.id);
    await session.db.updateRow<SeatAssignment>(
      $seatAssignment,
      columns: [SeatAssignment.t.seatId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [SeatAssignment] and [StudentMembership]
  /// by setting the [SeatAssignment]'s foreign key `studentMembershipId` to refer to the [StudentMembership].
  Future<void> studentMembership(
    _i1.DatabaseSession session,
    SeatAssignment seatAssignment,
    _i3.StudentMembership studentMembership, {
    _i1.Transaction? transaction,
  }) async {
    if (seatAssignment.id == null) {
      throw ArgumentError.notNull('seatAssignment.id');
    }
    if (studentMembership.id == null) {
      throw ArgumentError.notNull('studentMembership.id');
    }

    var $seatAssignment = seatAssignment.copyWith(
      studentMembershipId: studentMembership.id,
    );
    await session.db.updateRow<SeatAssignment>(
      $seatAssignment,
      columns: [SeatAssignment.t.studentMembershipId],
      transaction: transaction,
    );
  }
}
