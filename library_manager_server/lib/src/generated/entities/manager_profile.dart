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
import '../enums/manager_role.dart' as _i3;
import 'package:library_manager_server/src/generated/protocol.dart' as _i4;

abstract class ManagerProfile
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  ManagerProfile._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.userId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    bool? isActive,
    this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isActive = isActive ?? true;

  factory ManagerProfile({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required _i1.UuidValue userId,
    required String fullName,
    required String email,
    required String phone,
    required _i3.ManagerRole role,
    bool? isActive,
    DateTime? lastLoginAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _ManagerProfileImpl;

  factory ManagerProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return ManagerProfile(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      libraryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['libraryId'],
      ),
      branch: jsonSerialization['branch'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Library>(
              jsonSerialization['branch'],
            ),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      role: _i3.ManagerRole.fromJson((jsonSerialization['role'] as String)),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      lastLoginAt: jsonSerialization['lastLoginAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastLoginAt'],
            ),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      deletedAt: jsonSerialization['deletedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['deletedAt']),
    );
  }

  static final t = ManagerProfileTable();

  static const db = ManagerProfileRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  _i1.UuidValue userId;

  String fullName;

  String email;

  String phone;

  _i3.ManagerRole role;

  bool isActive;

  DateTime? lastLoginAt;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [ManagerProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ManagerProfile copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    _i1.UuidValue? userId,
    String? fullName,
    String? email,
    String? phone,
    _i3.ManagerRole? role,
    bool? isActive,
    DateTime? lastLoginAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagerProfile',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'userId': userId.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      'isActive': isActive,
      if (lastLoginAt != null) 'lastLoginAt': lastLoginAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ManagerProfile',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJsonForProtocol(),
      'userId': userId.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role.toJson(),
      'isActive': isActive,
      if (lastLoginAt != null) 'lastLoginAt': lastLoginAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  static ManagerProfileInclude include({_i2.LibraryInclude? branch}) {
    return ManagerProfileInclude._(branch: branch);
  }

  static ManagerProfileIncludeList includeList({
    _i1.WhereExpressionBuilder<ManagerProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ManagerProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ManagerProfileTable>? orderByList,
    ManagerProfileInclude? include,
  }) {
    return ManagerProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ManagerProfile.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ManagerProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ManagerProfileImpl extends ManagerProfile {
  _ManagerProfileImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required _i1.UuidValue userId,
    required String fullName,
    required String email,
    required String phone,
    required _i3.ManagerRole role,
    bool? isActive,
    DateTime? lastLoginAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         userId: userId,
         fullName: fullName,
         email: email,
         phone: phone,
         role: role,
         isActive: isActive,
         lastLoginAt: lastLoginAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [ManagerProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ManagerProfile copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    _i1.UuidValue? userId,
    String? fullName,
    String? email,
    String? phone,
    _i3.ManagerRole? role,
    bool? isActive,
    Object? lastLoginAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return ManagerProfile(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      lastLoginAt: lastLoginAt is DateTime? ? lastLoginAt : this.lastLoginAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}

class ManagerProfileUpdateTable extends _i1.UpdateTable<ManagerProfileTable> {
  ManagerProfileUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> libraryId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.libraryId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> userId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.userId,
        value,
      );

  _i1.ColumnValue<String, String> fullName(String value) => _i1.ColumnValue(
    table.fullName,
    value,
  );

  _i1.ColumnValue<String, String> email(String value) => _i1.ColumnValue(
    table.email,
    value,
  );

  _i1.ColumnValue<String, String> phone(String value) => _i1.ColumnValue(
    table.phone,
    value,
  );

  _i1.ColumnValue<_i3.ManagerRole, _i3.ManagerRole> role(
    _i3.ManagerRole value,
  ) => _i1.ColumnValue(
    table.role,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> lastLoginAt(DateTime? value) =>
      _i1.ColumnValue(
        table.lastLoginAt,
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

  _i1.ColumnValue<DateTime, DateTime> deletedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.deletedAt,
        value,
      );
}

class ManagerProfileTable extends _i1.Table<_i1.UuidValue> {
  ManagerProfileTable({super.tableRelation})
    : super(tableName: 'manager_profiles') {
    updateTable = ManagerProfileUpdateTable(this);
    libraryId = _i1.ColumnUuid(
      'libraryId',
      this,
    );
    userId = _i1.ColumnUuid(
      'userId',
      this,
    );
    fullName = _i1.ColumnString(
      'fullName',
      this,
    );
    email = _i1.ColumnString(
      'email',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byName,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    lastLoginAt = _i1.ColumnDateTime(
      'lastLoginAt',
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
    deletedAt = _i1.ColumnDateTime(
      'deletedAt',
      this,
    );
  }

  late final ManagerProfileUpdateTable updateTable;

  late final _i1.ColumnUuid libraryId;

  _i2.LibraryTable? _branch;

  late final _i1.ColumnUuid userId;

  late final _i1.ColumnString fullName;

  late final _i1.ColumnString email;

  late final _i1.ColumnString phone;

  late final _i1.ColumnEnum<_i3.ManagerRole> role;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime lastLoginAt;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnDateTime deletedAt;

  _i2.LibraryTable get branch {
    if (_branch != null) return _branch!;
    _branch = _i1.createRelationTable(
      relationFieldName: 'branch',
      field: ManagerProfile.t.libraryId,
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
    userId,
    fullName,
    email,
    phone,
    role,
    isActive,
    lastLoginAt,
    createdAt,
    updatedAt,
    deletedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'branch') {
      return branch;
    }
    return null;
  }
}

class ManagerProfileInclude extends _i1.IncludeObject {
  ManagerProfileInclude._({_i2.LibraryInclude? branch}) {
    _branch = branch;
  }

  _i2.LibraryInclude? _branch;

  @override
  Map<String, _i1.Include?> get includes => {'branch': _branch};

  @override
  _i1.Table<_i1.UuidValue> get table => ManagerProfile.t;
}

class ManagerProfileIncludeList extends _i1.IncludeList {
  ManagerProfileIncludeList._({
    _i1.WhereExpressionBuilder<ManagerProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ManagerProfile.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => ManagerProfile.t;
}

class ManagerProfileRepository {
  const ManagerProfileRepository._();

  final attachRow = const ManagerProfileAttachRowRepository._();

  /// Returns a list of [ManagerProfile]s matching the given query parameters.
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
  Future<List<ManagerProfile>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ManagerProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ManagerProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ManagerProfileTable>? orderByList,
    _i1.Transaction? transaction,
    ManagerProfileInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ManagerProfile>(
      where: where?.call(ManagerProfile.t),
      orderBy: orderBy?.call(ManagerProfile.t),
      orderByList: orderByList?.call(ManagerProfile.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ManagerProfile] matching the given query parameters.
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
  Future<ManagerProfile?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ManagerProfileTable>? where,
    int? offset,
    _i1.OrderByBuilder<ManagerProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ManagerProfileTable>? orderByList,
    _i1.Transaction? transaction,
    ManagerProfileInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ManagerProfile>(
      where: where?.call(ManagerProfile.t),
      orderBy: orderBy?.call(ManagerProfile.t),
      orderByList: orderByList?.call(ManagerProfile.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ManagerProfile] by its [id] or null if no such row exists.
  Future<ManagerProfile?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    ManagerProfileInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ManagerProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ManagerProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [ManagerProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ManagerProfile>> insert(
    _i1.DatabaseSession session,
    List<ManagerProfile> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ManagerProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ManagerProfile] and returns the inserted row.
  ///
  /// The returned [ManagerProfile] will have its `id` field set.
  Future<ManagerProfile> insertRow(
    _i1.DatabaseSession session,
    ManagerProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ManagerProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ManagerProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ManagerProfile>> update(
    _i1.DatabaseSession session,
    List<ManagerProfile> rows, {
    _i1.ColumnSelections<ManagerProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ManagerProfile>(
      rows,
      columns: columns?.call(ManagerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ManagerProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ManagerProfile> updateRow(
    _i1.DatabaseSession session,
    ManagerProfile row, {
    _i1.ColumnSelections<ManagerProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ManagerProfile>(
      row,
      columns: columns?.call(ManagerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ManagerProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ManagerProfile?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<ManagerProfileUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ManagerProfile>(
      id,
      columnValues: columnValues(ManagerProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ManagerProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ManagerProfile>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ManagerProfileUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ManagerProfileTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ManagerProfileTable>? orderBy,
    _i1.OrderByListBuilder<ManagerProfileTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ManagerProfile>(
      columnValues: columnValues(ManagerProfile.t.updateTable),
      where: where(ManagerProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ManagerProfile.t),
      orderByList: orderByList?.call(ManagerProfile.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ManagerProfile]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ManagerProfile>> delete(
    _i1.DatabaseSession session,
    List<ManagerProfile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ManagerProfile>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ManagerProfile].
  Future<ManagerProfile> deleteRow(
    _i1.DatabaseSession session,
    ManagerProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ManagerProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ManagerProfile>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ManagerProfileTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ManagerProfile>(
      where: where(ManagerProfile.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ManagerProfileTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ManagerProfile>(
      where: where?.call(ManagerProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ManagerProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ManagerProfileTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ManagerProfile>(
      where: where(ManagerProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ManagerProfileAttachRowRepository {
  const ManagerProfileAttachRowRepository._();

  /// Creates a relation between the given [ManagerProfile] and [Library]
  /// by setting the [ManagerProfile]'s foreign key `libraryId` to refer to the [Library].
  Future<void> branch(
    _i1.DatabaseSession session,
    ManagerProfile managerProfile,
    _i2.Library branch, {
    _i1.Transaction? transaction,
  }) async {
    if (managerProfile.id == null) {
      throw ArgumentError.notNull('managerProfile.id');
    }
    if (branch.id == null) {
      throw ArgumentError.notNull('branch.id');
    }

    var $managerProfile = managerProfile.copyWith(libraryId: branch.id);
    await session.db.updateRow<ManagerProfile>(
      $managerProfile,
      columns: [ManagerProfile.t.libraryId],
      transaction: transaction,
    );
  }
}
