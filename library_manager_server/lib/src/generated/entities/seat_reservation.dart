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
import '../entities/student.dart' as _i3;
import '../enums/reservation_status.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class SeatReservation
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  SeatReservation._({
    _i1.UuidValue? id,
    required this.seatId,
    this.seat,
    required this.studentId,
    this.student,
    required this.reservedFrom,
    required this.reservedUntil,
    required this.expiresAt,
    double? reservationTokenFee,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       reservationTokenFee = reservationTokenFee ?? 0.0;

  factory SeatReservation({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentId,
    _i3.Student? student,
    required DateTime reservedFrom,
    required DateTime reservedUntil,
    required DateTime expiresAt,
    double? reservationTokenFee,
    required _i4.ReservationStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatReservationImpl;

  factory SeatReservation.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeatReservation(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      seatId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['seatId']),
      seat: jsonSerialization['seat'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Seat>(jsonSerialization['seat']),
      studentId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentId'],
      ),
      student: jsonSerialization['student'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.Student>(
              jsonSerialization['student'],
            ),
      reservedFrom: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['reservedFrom'],
      ),
      reservedUntil: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['reservedUntil'],
      ),
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      reservationTokenFee: (jsonSerialization['reservationTokenFee'] as num?)
          ?.toDouble(),
      status: _i4.ReservationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = SeatReservationTable();

  static const db = SeatReservationRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue seatId;

  _i2.Seat? seat;

  _i1.UuidValue studentId;

  _i3.Student? student;

  DateTime reservedFrom;

  DateTime reservedUntil;

  DateTime expiresAt;

  double reservationTokenFee;

  _i4.ReservationStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [SeatReservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SeatReservation copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    _i2.Seat? seat,
    _i1.UuidValue? studentId,
    _i3.Student? student,
    DateTime? reservedFrom,
    DateTime? reservedUntil,
    DateTime? expiresAt,
    double? reservationTokenFee,
    _i4.ReservationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeatReservation',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJson(),
      'studentId': studentId.toJson(),
      if (student != null) 'student': student?.toJson(),
      'reservedFrom': reservedFrom.toJson(),
      'reservedUntil': reservedUntil.toJson(),
      'expiresAt': expiresAt.toJson(),
      'reservationTokenFee': reservationTokenFee,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeatReservation',
      'id': id.toJson(),
      'seatId': seatId.toJson(),
      if (seat != null) 'seat': seat?.toJsonForProtocol(),
      'studentId': studentId.toJson(),
      if (student != null) 'student': student?.toJsonForProtocol(),
      'reservedFrom': reservedFrom.toJson(),
      'reservedUntil': reservedUntil.toJson(),
      'expiresAt': expiresAt.toJson(),
      'reservationTokenFee': reservationTokenFee,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SeatReservationInclude include({
    _i2.SeatInclude? seat,
    _i3.StudentInclude? student,
  }) {
    return SeatReservationInclude._(
      seat: seat,
      student: student,
    );
  }

  static SeatReservationIncludeList includeList({
    _i1.WhereExpressionBuilder<SeatReservationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatReservationTable>? orderByList,
    SeatReservationInclude? include,
  }) {
    return SeatReservationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SeatReservation.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SeatReservation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatReservationImpl extends SeatReservation {
  _SeatReservationImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue seatId,
    _i2.Seat? seat,
    required _i1.UuidValue studentId,
    _i3.Student? student,
    required DateTime reservedFrom,
    required DateTime reservedUntil,
    required DateTime expiresAt,
    double? reservationTokenFee,
    required _i4.ReservationStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         seatId: seatId,
         seat: seat,
         studentId: studentId,
         student: student,
         reservedFrom: reservedFrom,
         reservedUntil: reservedUntil,
         expiresAt: expiresAt,
         reservationTokenFee: reservationTokenFee,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SeatReservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SeatReservation copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? seatId,
    Object? seat = _Undefined,
    _i1.UuidValue? studentId,
    Object? student = _Undefined,
    DateTime? reservedFrom,
    DateTime? reservedUntil,
    DateTime? expiresAt,
    double? reservationTokenFee,
    _i4.ReservationStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SeatReservation(
      id: id ?? this.id,
      seatId: seatId ?? this.seatId,
      seat: seat is _i2.Seat? ? seat : this.seat?.copyWith(),
      studentId: studentId ?? this.studentId,
      student: student is _i3.Student? ? student : this.student?.copyWith(),
      reservedFrom: reservedFrom ?? this.reservedFrom,
      reservedUntil: reservedUntil ?? this.reservedUntil,
      expiresAt: expiresAt ?? this.expiresAt,
      reservationTokenFee: reservationTokenFee ?? this.reservationTokenFee,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SeatReservationUpdateTable extends _i1.UpdateTable<SeatReservationTable> {
  SeatReservationUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> seatId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.seatId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> studentId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.studentId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> reservedFrom(DateTime value) =>
      _i1.ColumnValue(
        table.reservedFrom,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> reservedUntil(DateTime value) =>
      _i1.ColumnValue(
        table.reservedUntil,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _i1.ColumnValue(
        table.expiresAt,
        value,
      );

  _i1.ColumnValue<double, double> reservationTokenFee(double value) =>
      _i1.ColumnValue(
        table.reservationTokenFee,
        value,
      );

  _i1.ColumnValue<_i4.ReservationStatus, _i4.ReservationStatus> status(
    _i4.ReservationStatus value,
  ) => _i1.ColumnValue(
    table.status,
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

class SeatReservationTable extends _i1.Table<_i1.UuidValue> {
  SeatReservationTable({super.tableRelation})
    : super(tableName: 'seat_reservations') {
    updateTable = SeatReservationUpdateTable(this);
    seatId = _i1.ColumnUuid(
      'seatId',
      this,
    );
    studentId = _i1.ColumnUuid(
      'studentId',
      this,
    );
    reservedFrom = _i1.ColumnDateTime(
      'reservedFrom',
      this,
    );
    reservedUntil = _i1.ColumnDateTime(
      'reservedUntil',
      this,
    );
    expiresAt = _i1.ColumnDateTime(
      'expiresAt',
      this,
    );
    reservationTokenFee = _i1.ColumnDouble(
      'reservationTokenFee',
      this,
      hasDefault: true,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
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

  late final SeatReservationUpdateTable updateTable;

  late final _i1.ColumnUuid seatId;

  _i2.SeatTable? _seat;

  late final _i1.ColumnUuid studentId;

  _i3.StudentTable? _student;

  late final _i1.ColumnDateTime reservedFrom;

  late final _i1.ColumnDateTime reservedUntil;

  late final _i1.ColumnDateTime expiresAt;

  late final _i1.ColumnDouble reservationTokenFee;

  late final _i1.ColumnEnum<_i4.ReservationStatus> status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.SeatTable get seat {
    if (_seat != null) return _seat!;
    _seat = _i1.createRelationTable(
      relationFieldName: 'seat',
      field: SeatReservation.t.seatId,
      foreignField: _i2.Seat.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SeatTable(tableRelation: foreignTableRelation),
    );
    return _seat!;
  }

  _i3.StudentTable get student {
    if (_student != null) return _student!;
    _student = _i1.createRelationTable(
      relationFieldName: 'student',
      field: SeatReservation.t.studentId,
      foreignField: _i3.Student.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.StudentTable(tableRelation: foreignTableRelation),
    );
    return _student!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    seatId,
    studentId,
    reservedFrom,
    reservedUntil,
    expiresAt,
    reservationTokenFee,
    status,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'seat') {
      return seat;
    }
    if (relationField == 'student') {
      return student;
    }
    return null;
  }
}

class SeatReservationInclude extends _i1.IncludeObject {
  SeatReservationInclude._({
    _i2.SeatInclude? seat,
    _i3.StudentInclude? student,
  }) {
    _seat = seat;
    _student = student;
  }

  _i2.SeatInclude? _seat;

  _i3.StudentInclude? _student;

  @override
  Map<String, _i1.Include?> get includes => {
    'seat': _seat,
    'student': _student,
  };

  @override
  _i1.Table<_i1.UuidValue> get table => SeatReservation.t;
}

class SeatReservationIncludeList extends _i1.IncludeList {
  SeatReservationIncludeList._({
    _i1.WhereExpressionBuilder<SeatReservationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SeatReservation.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => SeatReservation.t;
}

class SeatReservationRepository {
  const SeatReservationRepository._();

  final attachRow = const SeatReservationAttachRowRepository._();

  /// Returns a list of [SeatReservation]s matching the given query parameters.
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
  Future<List<SeatReservation>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatReservationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatReservationTable>? orderByList,
    _i1.Transaction? transaction,
    SeatReservationInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SeatReservation>(
      where: where?.call(SeatReservation.t),
      orderBy: orderBy?.call(SeatReservation.t),
      orderByList: orderByList?.call(SeatReservation.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [SeatReservation] matching the given query parameters.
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
  Future<SeatReservation?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatReservationTable>? where,
    int? offset,
    _i1.OrderByBuilder<SeatReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatReservationTable>? orderByList,
    _i1.Transaction? transaction,
    SeatReservationInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SeatReservation>(
      where: where?.call(SeatReservation.t),
      orderBy: orderBy?.call(SeatReservation.t),
      orderByList: orderByList?.call(SeatReservation.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SeatReservation] by its [id] or null if no such row exists.
  Future<SeatReservation?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    SeatReservationInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SeatReservation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SeatReservation]s in the list and returns the inserted rows.
  ///
  /// The returned [SeatReservation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<SeatReservation>> insert(
    _i1.DatabaseSession session,
    List<SeatReservation> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<SeatReservation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [SeatReservation] and returns the inserted row.
  ///
  /// The returned [SeatReservation] will have its `id` field set.
  Future<SeatReservation> insertRow(
    _i1.DatabaseSession session,
    SeatReservation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SeatReservation>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SeatReservation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SeatReservation>> update(
    _i1.DatabaseSession session,
    List<SeatReservation> rows, {
    _i1.ColumnSelections<SeatReservationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SeatReservation>(
      rows,
      columns: columns?.call(SeatReservation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SeatReservation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SeatReservation> updateRow(
    _i1.DatabaseSession session,
    SeatReservation row, {
    _i1.ColumnSelections<SeatReservationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SeatReservation>(
      row,
      columns: columns?.call(SeatReservation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SeatReservation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SeatReservation?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<SeatReservationUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SeatReservation>(
      id,
      columnValues: columnValues(SeatReservation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SeatReservation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SeatReservation>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<SeatReservationUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<SeatReservationTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatReservationTable>? orderBy,
    _i1.OrderByListBuilder<SeatReservationTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SeatReservation>(
      columnValues: columnValues(SeatReservation.t.updateTable),
      where: where(SeatReservation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SeatReservation.t),
      orderByList: orderByList?.call(SeatReservation.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SeatReservation]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SeatReservation>> delete(
    _i1.DatabaseSession session,
    List<SeatReservation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SeatReservation>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SeatReservation].
  Future<SeatReservation> deleteRow(
    _i1.DatabaseSession session,
    SeatReservation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SeatReservation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SeatReservation>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatReservationTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SeatReservation>(
      where: where(SeatReservation.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatReservationTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SeatReservation>(
      where: where?.call(SeatReservation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SeatReservation] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatReservationTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SeatReservation>(
      where: where(SeatReservation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class SeatReservationAttachRowRepository {
  const SeatReservationAttachRowRepository._();

  /// Creates a relation between the given [SeatReservation] and [Seat]
  /// by setting the [SeatReservation]'s foreign key `seatId` to refer to the [Seat].
  Future<void> seat(
    _i1.DatabaseSession session,
    SeatReservation seatReservation,
    _i2.Seat seat, {
    _i1.Transaction? transaction,
  }) async {
    if (seatReservation.id == null) {
      throw ArgumentError.notNull('seatReservation.id');
    }
    if (seat.id == null) {
      throw ArgumentError.notNull('seat.id');
    }

    var $seatReservation = seatReservation.copyWith(seatId: seat.id);
    await session.db.updateRow<SeatReservation>(
      $seatReservation,
      columns: [SeatReservation.t.seatId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [SeatReservation] and [Student]
  /// by setting the [SeatReservation]'s foreign key `studentId` to refer to the [Student].
  Future<void> student(
    _i1.DatabaseSession session,
    SeatReservation seatReservation,
    _i3.Student student, {
    _i1.Transaction? transaction,
  }) async {
    if (seatReservation.id == null) {
      throw ArgumentError.notNull('seatReservation.id');
    }
    if (student.id == null) {
      throw ArgumentError.notNull('student.id');
    }

    var $seatReservation = seatReservation.copyWith(studentId: student.id);
    await session.db.updateRow<SeatReservation>(
      $seatReservation,
      columns: [SeatReservation.t.studentId],
      transaction: transaction,
    );
  }
}
