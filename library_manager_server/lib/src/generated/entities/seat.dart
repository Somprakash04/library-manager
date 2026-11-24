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
import '../entities/section.dart' as _i2;
import '../enums/seat_type.dart' as _i3;
import '../enums/seat_status.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class Seat
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  Seat._({
    _i1.UuidValue? id,
    required this.sectionId,
    this.section,
    required this.seatNumber,
    required this.rowIndex,
    required this.colIndex,
    required this.seatType,
    required this.status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       hasPowerSocket = hasPowerSocket ?? true,
       hasLocker = hasLocker ?? false,
       isActive = isActive ?? true;

  factory Seat({
    _i1.UuidValue? id,
    required _i1.UuidValue sectionId,
    _i2.Section? section,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i3.SeatType seatType,
    required _i4.SeatStatus status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SeatImpl;

  factory Seat.fromJson(Map<String, dynamic> jsonSerialization) {
    return Seat(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      sectionId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['sectionId'],
      ),
      section: jsonSerialization['section'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Section>(
              jsonSerialization['section'],
            ),
      seatNumber: jsonSerialization['seatNumber'] as String,
      rowIndex: jsonSerialization['rowIndex'] as int,
      colIndex: jsonSerialization['colIndex'] as int,
      seatType: _i3.SeatType.fromJson(
        (jsonSerialization['seatType'] as String),
      ),
      status: _i4.SeatStatus.fromJson((jsonSerialization['status'] as String)),
      hasPowerSocket: jsonSerialization['hasPowerSocket'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPowerSocket']),
      hasLocker: jsonSerialization['hasLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasLocker']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = SeatTable();

  static const db = SeatRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue sectionId;

  _i2.Section? section;

  String seatNumber;

  int rowIndex;

  int colIndex;

  _i3.SeatType seatType;

  _i4.SeatStatus status;

  bool hasPowerSocket;

  bool hasLocker;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [Seat]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Seat copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? sectionId,
    _i2.Section? section,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i3.SeatType? seatType,
    _i4.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Seat',
      'id': id.toJson(),
      'sectionId': sectionId.toJson(),
      if (section != null) 'section': section?.toJson(),
      'seatNumber': seatNumber,
      'rowIndex': rowIndex,
      'colIndex': colIndex,
      'seatType': seatType.toJson(),
      'status': status.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Seat',
      'id': id.toJson(),
      'sectionId': sectionId.toJson(),
      if (section != null) 'section': section?.toJsonForProtocol(),
      'seatNumber': seatNumber,
      'rowIndex': rowIndex,
      'colIndex': colIndex,
      'seatType': seatType.toJson(),
      'status': status.toJson(),
      'hasPowerSocket': hasPowerSocket,
      'hasLocker': hasLocker,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SeatInclude include({_i2.SectionInclude? section}) {
    return SeatInclude._(section: section);
  }

  static SeatIncludeList includeList({
    _i1.WhereExpressionBuilder<SeatTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatTable>? orderByList,
    SeatInclude? include,
  }) {
    return SeatIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Seat.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Seat.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeatImpl extends Seat {
  _SeatImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue sectionId,
    _i2.Section? section,
    required String seatNumber,
    required int rowIndex,
    required int colIndex,
    required _i3.SeatType seatType,
    required _i4.SeatStatus status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         sectionId: sectionId,
         section: section,
         seatNumber: seatNumber,
         rowIndex: rowIndex,
         colIndex: colIndex,
         seatType: seatType,
         status: status,
         hasPowerSocket: hasPowerSocket,
         hasLocker: hasLocker,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Seat]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Seat copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? sectionId,
    Object? section = _Undefined,
    String? seatNumber,
    int? rowIndex,
    int? colIndex,
    _i3.SeatType? seatType,
    _i4.SeatStatus? status,
    bool? hasPowerSocket,
    bool? hasLocker,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Seat(
      id: id ?? this.id,
      sectionId: sectionId ?? this.sectionId,
      section: section is _i2.Section? ? section : this.section?.copyWith(),
      seatNumber: seatNumber ?? this.seatNumber,
      rowIndex: rowIndex ?? this.rowIndex,
      colIndex: colIndex ?? this.colIndex,
      seatType: seatType ?? this.seatType,
      status: status ?? this.status,
      hasPowerSocket: hasPowerSocket ?? this.hasPowerSocket,
      hasLocker: hasLocker ?? this.hasLocker,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SeatUpdateTable extends _i1.UpdateTable<SeatTable> {
  SeatUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> sectionId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.sectionId,
    value,
  );

  _i1.ColumnValue<String, String> seatNumber(String value) => _i1.ColumnValue(
    table.seatNumber,
    value,
  );

  _i1.ColumnValue<int, int> rowIndex(int value) => _i1.ColumnValue(
    table.rowIndex,
    value,
  );

  _i1.ColumnValue<int, int> colIndex(int value) => _i1.ColumnValue(
    table.colIndex,
    value,
  );

  _i1.ColumnValue<_i3.SeatType, _i3.SeatType> seatType(_i3.SeatType value) =>
      _i1.ColumnValue(
        table.seatType,
        value,
      );

  _i1.ColumnValue<_i4.SeatStatus, _i4.SeatStatus> status(
    _i4.SeatStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<bool, bool> hasPowerSocket(bool value) => _i1.ColumnValue(
    table.hasPowerSocket,
    value,
  );

  _i1.ColumnValue<bool, bool> hasLocker(bool value) => _i1.ColumnValue(
    table.hasLocker,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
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

class SeatTable extends _i1.Table<_i1.UuidValue> {
  SeatTable({super.tableRelation}) : super(tableName: 'seats') {
    updateTable = SeatUpdateTable(this);
    sectionId = _i1.ColumnUuid(
      'sectionId',
      this,
    );
    seatNumber = _i1.ColumnString(
      'seatNumber',
      this,
    );
    rowIndex = _i1.ColumnInt(
      'rowIndex',
      this,
    );
    colIndex = _i1.ColumnInt(
      'colIndex',
      this,
    );
    seatType = _i1.ColumnEnum(
      'seatType',
      this,
      _i1.EnumSerialization.byName,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    hasPowerSocket = _i1.ColumnBool(
      'hasPowerSocket',
      this,
      hasDefault: true,
    );
    hasLocker = _i1.ColumnBool(
      'hasLocker',
      this,
      hasDefault: true,
    );
    isActive = _i1.ColumnBool(
      'isActive',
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

  late final SeatUpdateTable updateTable;

  late final _i1.ColumnUuid sectionId;

  _i2.SectionTable? _section;

  late final _i1.ColumnString seatNumber;

  late final _i1.ColumnInt rowIndex;

  late final _i1.ColumnInt colIndex;

  late final _i1.ColumnEnum<_i3.SeatType> seatType;

  late final _i1.ColumnEnum<_i4.SeatStatus> status;

  late final _i1.ColumnBool hasPowerSocket;

  late final _i1.ColumnBool hasLocker;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.SectionTable get section {
    if (_section != null) return _section!;
    _section = _i1.createRelationTable(
      relationFieldName: 'section',
      field: Seat.t.sectionId,
      foreignField: _i2.Section.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.SectionTable(tableRelation: foreignTableRelation),
    );
    return _section!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    sectionId,
    seatNumber,
    rowIndex,
    colIndex,
    seatType,
    status,
    hasPowerSocket,
    hasLocker,
    isActive,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'section') {
      return section;
    }
    return null;
  }
}

class SeatInclude extends _i1.IncludeObject {
  SeatInclude._({_i2.SectionInclude? section}) {
    _section = section;
  }

  _i2.SectionInclude? _section;

  @override
  Map<String, _i1.Include?> get includes => {'section': _section};

  @override
  _i1.Table<_i1.UuidValue> get table => Seat.t;
}

class SeatIncludeList extends _i1.IncludeList {
  SeatIncludeList._({
    _i1.WhereExpressionBuilder<SeatTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Seat.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Seat.t;
}

class SeatRepository {
  const SeatRepository._();

  final attachRow = const SeatAttachRowRepository._();

  /// Returns a list of [Seat]s matching the given query parameters.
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
  Future<List<Seat>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatTable>? orderByList,
    _i1.Transaction? transaction,
    SeatInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Seat>(
      where: where?.call(Seat.t),
      orderBy: orderBy?.call(Seat.t),
      orderByList: orderByList?.call(Seat.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Seat] matching the given query parameters.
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
  Future<Seat?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatTable>? where,
    int? offset,
    _i1.OrderByBuilder<SeatTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SeatTable>? orderByList,
    _i1.Transaction? transaction,
    SeatInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Seat>(
      where: where?.call(Seat.t),
      orderBy: orderBy?.call(Seat.t),
      orderByList: orderByList?.call(Seat.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Seat] by its [id] or null if no such row exists.
  Future<Seat?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    SeatInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Seat>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Seat]s in the list and returns the inserted rows.
  ///
  /// The returned [Seat]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Seat>> insert(
    _i1.DatabaseSession session,
    List<Seat> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Seat>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Seat] and returns the inserted row.
  ///
  /// The returned [Seat] will have its `id` field set.
  Future<Seat> insertRow(
    _i1.DatabaseSession session,
    Seat row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Seat>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Seat]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Seat>> update(
    _i1.DatabaseSession session,
    List<Seat> rows, {
    _i1.ColumnSelections<SeatTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Seat>(
      rows,
      columns: columns?.call(Seat.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Seat]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Seat> updateRow(
    _i1.DatabaseSession session,
    Seat row, {
    _i1.ColumnSelections<SeatTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Seat>(
      row,
      columns: columns?.call(Seat.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Seat] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Seat?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<SeatUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Seat>(
      id,
      columnValues: columnValues(Seat.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Seat]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Seat>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<SeatUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SeatTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SeatTable>? orderBy,
    _i1.OrderByListBuilder<SeatTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Seat>(
      columnValues: columnValues(Seat.t.updateTable),
      where: where(Seat.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Seat.t),
      orderByList: orderByList?.call(Seat.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Seat]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Seat>> delete(
    _i1.DatabaseSession session,
    List<Seat> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Seat>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Seat].
  Future<Seat> deleteRow(
    _i1.DatabaseSession session,
    Seat row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Seat>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Seat>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Seat>(
      where: where(Seat.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<SeatTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Seat>(
      where: where?.call(Seat.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Seat] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<SeatTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Seat>(
      where: where(Seat.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class SeatAttachRowRepository {
  const SeatAttachRowRepository._();

  /// Creates a relation between the given [Seat] and [Section]
  /// by setting the [Seat]'s foreign key `sectionId` to refer to the [Section].
  Future<void> section(
    _i1.DatabaseSession session,
    Seat seat,
    _i2.Section section, {
    _i1.Transaction? transaction,
  }) async {
    if (seat.id == null) {
      throw ArgumentError.notNull('seat.id');
    }
    if (section.id == null) {
      throw ArgumentError.notNull('section.id');
    }

    var $seat = seat.copyWith(sectionId: section.id);
    await session.db.updateRow<Seat>(
      $seat,
      columns: [Seat.t.sectionId],
      transaction: transaction,
    );
  }
}
