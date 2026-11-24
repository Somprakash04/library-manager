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

abstract class AuditLog
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  AuditLog._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.actorId,
    required this.action,
    required this.entityName,
    this.entityId,
    this.oldValuesJson,
    this.newValuesJson,
    this.ipAddress,
    this.userAgent,
    required this.createdAt,
  }) : id = id ?? const _i1.Uuid().v4obj();

  factory AuditLog({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required _i1.UuidValue actorId,
    required String action,
    required String entityName,
    _i1.UuidValue? entityId,
    String? oldValuesJson,
    String? newValuesJson,
    String? ipAddress,
    String? userAgent,
    required DateTime createdAt,
  }) = _AuditLogImpl;

  factory AuditLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLog(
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
      actorId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['actorId'],
      ),
      action: jsonSerialization['action'] as String,
      entityName: jsonSerialization['entityName'] as String,
      entityId: jsonSerialization['entityId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['entityId']),
      oldValuesJson: jsonSerialization['oldValuesJson'] as String?,
      newValuesJson: jsonSerialization['newValuesJson'] as String?,
      ipAddress: jsonSerialization['ipAddress'] as String?,
      userAgent: jsonSerialization['userAgent'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AuditLogTable();

  static const db = AuditLogRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  _i1.UuidValue actorId;

  String action;

  String entityName;

  _i1.UuidValue? entityId;

  String? oldValuesJson;

  String? newValuesJson;

  String? ipAddress;

  String? userAgent;

  DateTime createdAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AuditLog copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    _i1.UuidValue? actorId,
    String? action,
    String? entityName,
    _i1.UuidValue? entityId,
    String? oldValuesJson,
    String? newValuesJson,
    String? ipAddress,
    String? userAgent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLog',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'actorId': actorId.toJson(),
      'action': action,
      'entityName': entityName,
      if (entityId != null) 'entityId': entityId?.toJson(),
      if (oldValuesJson != null) 'oldValuesJson': oldValuesJson,
      if (newValuesJson != null) 'newValuesJson': newValuesJson,
      if (ipAddress != null) 'ipAddress': ipAddress,
      if (userAgent != null) 'userAgent': userAgent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLog',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJsonForProtocol(),
      'actorId': actorId.toJson(),
      'action': action,
      'entityName': entityName,
      if (entityId != null) 'entityId': entityId?.toJson(),
      if (oldValuesJson != null) 'oldValuesJson': oldValuesJson,
      if (newValuesJson != null) 'newValuesJson': newValuesJson,
      if (ipAddress != null) 'ipAddress': ipAddress,
      if (userAgent != null) 'userAgent': userAgent,
      'createdAt': createdAt.toJson(),
    };
  }

  static AuditLogInclude include({_i2.LibraryInclude? branch}) {
    return AuditLogInclude._(branch: branch);
  }

  static AuditLogIncludeList includeList({
    _i1.WhereExpressionBuilder<AuditLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AuditLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AuditLogTable>? orderByList,
    AuditLogInclude? include,
  }) {
    return AuditLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AuditLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AuditLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditLogImpl extends AuditLog {
  _AuditLogImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required _i1.UuidValue actorId,
    required String action,
    required String entityName,
    _i1.UuidValue? entityId,
    String? oldValuesJson,
    String? newValuesJson,
    String? ipAddress,
    String? userAgent,
    required DateTime createdAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         actorId: actorId,
         action: action,
         entityName: entityName,
         entityId: entityId,
         oldValuesJson: oldValuesJson,
         newValuesJson: newValuesJson,
         ipAddress: ipAddress,
         userAgent: userAgent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AuditLog copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    _i1.UuidValue? actorId,
    String? action,
    String? entityName,
    Object? entityId = _Undefined,
    Object? oldValuesJson = _Undefined,
    Object? newValuesJson = _Undefined,
    Object? ipAddress = _Undefined,
    Object? userAgent = _Undefined,
    DateTime? createdAt,
  }) {
    return AuditLog(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      actorId: actorId ?? this.actorId,
      action: action ?? this.action,
      entityName: entityName ?? this.entityName,
      entityId: entityId is _i1.UuidValue? ? entityId : this.entityId,
      oldValuesJson: oldValuesJson is String?
          ? oldValuesJson
          : this.oldValuesJson,
      newValuesJson: newValuesJson is String?
          ? newValuesJson
          : this.newValuesJson,
      ipAddress: ipAddress is String? ? ipAddress : this.ipAddress,
      userAgent: userAgent is String? ? userAgent : this.userAgent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AuditLogUpdateTable extends _i1.UpdateTable<AuditLogTable> {
  AuditLogUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> libraryId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.libraryId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> actorId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.actorId,
        value,
      );

  _i1.ColumnValue<String, String> action(String value) => _i1.ColumnValue(
    table.action,
    value,
  );

  _i1.ColumnValue<String, String> entityName(String value) => _i1.ColumnValue(
    table.entityName,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> entityId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.entityId,
    value,
  );

  _i1.ColumnValue<String, String> oldValuesJson(String? value) =>
      _i1.ColumnValue(
        table.oldValuesJson,
        value,
      );

  _i1.ColumnValue<String, String> newValuesJson(String? value) =>
      _i1.ColumnValue(
        table.newValuesJson,
        value,
      );

  _i1.ColumnValue<String, String> ipAddress(String? value) => _i1.ColumnValue(
    table.ipAddress,
    value,
  );

  _i1.ColumnValue<String, String> userAgent(String? value) => _i1.ColumnValue(
    table.userAgent,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class AuditLogTable extends _i1.Table<_i1.UuidValue> {
  AuditLogTable({super.tableRelation}) : super(tableName: 'audit_logs') {
    updateTable = AuditLogUpdateTable(this);
    libraryId = _i1.ColumnUuid(
      'libraryId',
      this,
    );
    actorId = _i1.ColumnUuid(
      'actorId',
      this,
    );
    action = _i1.ColumnString(
      'action',
      this,
    );
    entityName = _i1.ColumnString(
      'entityName',
      this,
    );
    entityId = _i1.ColumnUuid(
      'entityId',
      this,
    );
    oldValuesJson = _i1.ColumnString(
      'oldValuesJson',
      this,
    );
    newValuesJson = _i1.ColumnString(
      'newValuesJson',
      this,
    );
    ipAddress = _i1.ColumnString(
      'ipAddress',
      this,
    );
    userAgent = _i1.ColumnString(
      'userAgent',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AuditLogUpdateTable updateTable;

  late final _i1.ColumnUuid libraryId;

  _i2.LibraryTable? _branch;

  late final _i1.ColumnUuid actorId;

  late final _i1.ColumnString action;

  late final _i1.ColumnString entityName;

  late final _i1.ColumnUuid entityId;

  late final _i1.ColumnString oldValuesJson;

  late final _i1.ColumnString newValuesJson;

  late final _i1.ColumnString ipAddress;

  late final _i1.ColumnString userAgent;

  late final _i1.ColumnDateTime createdAt;

  _i2.LibraryTable get branch {
    if (_branch != null) return _branch!;
    _branch = _i1.createRelationTable(
      relationFieldName: 'branch',
      field: AuditLog.t.libraryId,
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
    actorId,
    action,
    entityName,
    entityId,
    oldValuesJson,
    newValuesJson,
    ipAddress,
    userAgent,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'branch') {
      return branch;
    }
    return null;
  }
}

class AuditLogInclude extends _i1.IncludeObject {
  AuditLogInclude._({_i2.LibraryInclude? branch}) {
    _branch = branch;
  }

  _i2.LibraryInclude? _branch;

  @override
  Map<String, _i1.Include?> get includes => {'branch': _branch};

  @override
  _i1.Table<_i1.UuidValue> get table => AuditLog.t;
}

class AuditLogIncludeList extends _i1.IncludeList {
  AuditLogIncludeList._({
    _i1.WhereExpressionBuilder<AuditLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AuditLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => AuditLog.t;
}

class AuditLogRepository {
  const AuditLogRepository._();

  final attachRow = const AuditLogAttachRowRepository._();

  /// Returns a list of [AuditLog]s matching the given query parameters.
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
  Future<List<AuditLog>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AuditLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AuditLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AuditLogTable>? orderByList,
    _i1.Transaction? transaction,
    AuditLogInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AuditLog>(
      where: where?.call(AuditLog.t),
      orderBy: orderBy?.call(AuditLog.t),
      orderByList: orderByList?.call(AuditLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AuditLog] matching the given query parameters.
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
  Future<AuditLog?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AuditLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<AuditLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AuditLogTable>? orderByList,
    _i1.Transaction? transaction,
    AuditLogInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AuditLog>(
      where: where?.call(AuditLog.t),
      orderBy: orderBy?.call(AuditLog.t),
      orderByList: orderByList?.call(AuditLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AuditLog] by its [id] or null if no such row exists.
  Future<AuditLog?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    AuditLogInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AuditLog>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AuditLog]s in the list and returns the inserted rows.
  ///
  /// The returned [AuditLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AuditLog>> insert(
    _i1.DatabaseSession session,
    List<AuditLog> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AuditLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AuditLog] and returns the inserted row.
  ///
  /// The returned [AuditLog] will have its `id` field set.
  Future<AuditLog> insertRow(
    _i1.DatabaseSession session,
    AuditLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AuditLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AuditLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AuditLog>> update(
    _i1.DatabaseSession session,
    List<AuditLog> rows, {
    _i1.ColumnSelections<AuditLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AuditLog>(
      rows,
      columns: columns?.call(AuditLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AuditLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AuditLog> updateRow(
    _i1.DatabaseSession session,
    AuditLog row, {
    _i1.ColumnSelections<AuditLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AuditLog>(
      row,
      columns: columns?.call(AuditLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AuditLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AuditLog?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<AuditLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AuditLog>(
      id,
      columnValues: columnValues(AuditLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AuditLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AuditLog>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AuditLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AuditLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AuditLogTable>? orderBy,
    _i1.OrderByListBuilder<AuditLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AuditLog>(
      columnValues: columnValues(AuditLog.t.updateTable),
      where: where(AuditLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AuditLog.t),
      orderByList: orderByList?.call(AuditLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AuditLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AuditLog>> delete(
    _i1.DatabaseSession session,
    List<AuditLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AuditLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AuditLog].
  Future<AuditLog> deleteRow(
    _i1.DatabaseSession session,
    AuditLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AuditLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AuditLog>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AuditLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AuditLog>(
      where: where(AuditLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AuditLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AuditLog>(
      where: where?.call(AuditLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AuditLog] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AuditLogTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AuditLog>(
      where: where(AuditLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AuditLogAttachRowRepository {
  const AuditLogAttachRowRepository._();

  /// Creates a relation between the given [AuditLog] and [Library]
  /// by setting the [AuditLog]'s foreign key `libraryId` to refer to the [Library].
  Future<void> branch(
    _i1.DatabaseSession session,
    AuditLog auditLog,
    _i2.Library branch, {
    _i1.Transaction? transaction,
  }) async {
    if (auditLog.id == null) {
      throw ArgumentError.notNull('auditLog.id');
    }
    if (branch.id == null) {
      throw ArgumentError.notNull('branch.id');
    }

    var $auditLog = auditLog.copyWith(libraryId: branch.id);
    await session.db.updateRow<AuditLog>(
      $auditLog,
      columns: [AuditLog.t.libraryId],
      transaction: transaction,
    );
  }
}
