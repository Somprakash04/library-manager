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
import '../entities/library.dart' as _i2;
import 'package:library_manager_server/src/generated/protocol.dart' as _i3;

abstract class Floor
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  Floor._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.name,
    required this.floorNumber,
    this.description,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isActive = isActive ?? true;

  factory Floor({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required int floorNumber,
    String? description,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _FloorImpl;

  factory Floor.fromJson(Map<String, dynamic> jsonSerialization) {
    return Floor(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      libraryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['libraryId'],
      ),
      branch: jsonSerialization['branch'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.Library>(
              jsonSerialization['branch'],
            ),
      name: jsonSerialization['name'] as String,
      floorNumber: jsonSerialization['floorNumber'] as int,
      description: jsonSerialization['description'] as String?,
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

  static final t = FloorTable();

  static const db = FloorRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  String name;

  int floorNumber;

  String? description;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [Floor]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Floor copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    String? name,
    int? floorNumber,
    String? description,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Floor',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'name': name,
      'floorNumber': floorNumber,
      if (description != null) 'description': description,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Floor',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJsonForProtocol(),
      'name': name,
      'floorNumber': floorNumber,
      if (description != null) 'description': description,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static FloorInclude include({_i2.LibraryInclude? branch}) {
    return FloorInclude._(branch: branch);
  }

  static FloorIncludeList includeList({
    _i1.WhereExpressionBuilder<FloorTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FloorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FloorTable>? orderByList,
    FloorInclude? include,
  }) {
    return FloorIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Floor.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Floor.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FloorImpl extends Floor {
  _FloorImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required int floorNumber,
    String? description,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         name: name,
         floorNumber: floorNumber,
         description: description,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Floor]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Floor copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    String? name,
    int? floorNumber,
    Object? description = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Floor(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      name: name ?? this.name,
      floorNumber: floorNumber ?? this.floorNumber,
      description: description is String? ? description : this.description,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class FloorUpdateTable extends _i1.UpdateTable<FloorTable> {
  FloorUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> libraryId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.libraryId,
    value,
  );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> floorNumber(int value) => _i1.ColumnValue(
    table.floorNumber,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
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

class FloorTable extends _i1.Table<_i1.UuidValue> {
  FloorTable({super.tableRelation}) : super(tableName: 'floors') {
    updateTable = FloorUpdateTable(this);
    libraryId = _i1.ColumnUuid(
      'libraryId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    floorNumber = _i1.ColumnInt(
      'floorNumber',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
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

  late final FloorUpdateTable updateTable;

  late final _i1.ColumnUuid libraryId;

  _i2.LibraryTable? _branch;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt floorNumber;

  late final _i1.ColumnString description;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  _i2.LibraryTable get branch {
    if (_branch != null) return _branch!;
    _branch = _i1.createRelationTable(
      relationFieldName: 'branch',
      field: Floor.t.libraryId,
      foreignField: _i2.Library.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.LibraryTable(tableRelation: foreignTableRelation),
    );
    return _branch!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    libraryId,
    name,
    floorNumber,
    description,
    isActive,
    createdAt,
    updatedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'branch') {
      return branch;
    }
    return null;
  }
}

class FloorInclude extends _i1.IncludeObject {
  FloorInclude._({_i2.LibraryInclude? branch}) {
    _branch = branch;
  }

  _i2.LibraryInclude? _branch;

  @override
  Map<String, _i1.Include?> get includes => {'branch': _branch};

  @override
  _i1.Table<_i1.UuidValue> get table => Floor.t;
}

class FloorIncludeList extends _i1.IncludeList {
  FloorIncludeList._({
    _i1.WhereExpressionBuilder<FloorTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Floor.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Floor.t;
}

class FloorRepository {
  const FloorRepository._();

  final attachRow = const FloorAttachRowRepository._();

  /// Returns a list of [Floor]s matching the given query parameters.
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
  Future<List<Floor>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FloorTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FloorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FloorTable>? orderByList,
    _i1.Transaction? transaction,
    FloorInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Floor>(
      where: where?.call(Floor.t),
      orderBy: orderBy?.call(Floor.t),
      orderByList: orderByList?.call(Floor.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Floor] matching the given query parameters.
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
  Future<Floor?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FloorTable>? where,
    int? offset,
    _i1.OrderByBuilder<FloorTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FloorTable>? orderByList,
    _i1.Transaction? transaction,
    FloorInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Floor>(
      where: where?.call(Floor.t),
      orderBy: orderBy?.call(Floor.t),
      orderByList: orderByList?.call(Floor.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Floor] by its [id] or null if no such row exists.
  Future<Floor?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    FloorInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Floor>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Floor]s in the list and returns the inserted rows.
  ///
  /// The returned [Floor]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Floor>> insert(
    _i1.DatabaseSession session,
    List<Floor> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Floor>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Floor] and returns the inserted row.
  ///
  /// The returned [Floor] will have its `id` field set.
  Future<Floor> insertRow(
    _i1.DatabaseSession session,
    Floor row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Floor>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Floor]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Floor>> update(
    _i1.DatabaseSession session,
    List<Floor> rows, {
    _i1.ColumnSelections<FloorTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Floor>(
      rows,
      columns: columns?.call(Floor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Floor]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Floor> updateRow(
    _i1.DatabaseSession session,
    Floor row, {
    _i1.ColumnSelections<FloorTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Floor>(
      row,
      columns: columns?.call(Floor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Floor] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Floor?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<FloorUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Floor>(
      id,
      columnValues: columnValues(Floor.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Floor]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Floor>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<FloorUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<FloorTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FloorTable>? orderBy,
    _i1.OrderByListBuilder<FloorTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Floor>(
      columnValues: columnValues(Floor.t.updateTable),
      where: where(Floor.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Floor.t),
      orderByList: orderByList?.call(Floor.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Floor]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Floor>> delete(
    _i1.DatabaseSession session,
    List<Floor> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Floor>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Floor].
  Future<Floor> deleteRow(
    _i1.DatabaseSession session,
    Floor row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Floor>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Floor>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FloorTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Floor>(
      where: where(Floor.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FloorTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Floor>(
      where: where?.call(Floor.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Floor] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FloorTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Floor>(
      where: where(Floor.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FloorAttachRowRepository {
  const FloorAttachRowRepository._();

  /// Creates a relation between the given [Floor] and [Library]
  /// by setting the [Floor]'s foreign key `libraryId` to refer to the [Library].
  Future<void> branch(
    _i1.DatabaseSession session,
    Floor floor,
    _i2.Library branch, {
    _i1.Transaction? transaction,
  }) async {
    if (floor.id == null) {
      throw ArgumentError.notNull('floor.id');
    }
    if (branch.id == null) {
      throw ArgumentError.notNull('branch.id');
    }

    var $floor = floor.copyWith(libraryId: branch.id);
    await session.db.updateRow<Floor>(
      $floor,
      columns: [Floor.t.libraryId],
      transaction: transaction,
    );
  }
}
