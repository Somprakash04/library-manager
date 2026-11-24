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

import 'package:serverpod/serverpod.dart' as _i1;

abstract class Library
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  Library._({
    _i1.UuidValue? id,
    required this.name,
    required this.slug,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    this.operatingHours,
    this.settingsJson,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       isActive = isActive ?? true;

  factory Library({
    _i1.UuidValue? id,
    required String name,
    required String slug,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String state,
    required String pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _LibraryImpl;

  factory Library.fromJson(Map<String, dynamic> jsonSerialization) {
    return Library(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      address: jsonSerialization['address'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      pincode: jsonSerialization['pincode'] as String,
      operatingHours: jsonSerialization['operatingHours'] as String?,
      settingsJson: jsonSerialization['settingsJson'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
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

  static final t = LibraryTable();

  static const db = LibraryRepository._();

  @override
  _i1.UuidValue id;

  String name;

  String slug;

  String email;

  String phone;

  String address;

  String city;

  String state;

  String pincode;

  String? operatingHours;

  String? settingsJson;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [Library]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Library copyWith({
    _i1.UuidValue? id,
    String? name,
    String? slug,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Library',
      'id': id.toJson(),
      'name': name,
      'slug': slug,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      if (operatingHours != null) 'operatingHours': operatingHours,
      if (settingsJson != null) 'settingsJson': settingsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Library',
      'id': id.toJson(),
      'name': name,
      'slug': slug,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      if (operatingHours != null) 'operatingHours': operatingHours,
      if (settingsJson != null) 'settingsJson': settingsJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  static LibraryInclude include() {
    return LibraryInclude._();
  }

  static LibraryIncludeList includeList({
    _i1.WhereExpressionBuilder<LibraryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LibraryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryTable>? orderByList,
    LibraryInclude? include,
  }) {
    return LibraryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Library.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Library.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LibraryImpl extends Library {
  _LibraryImpl({
    _i1.UuidValue? id,
    required String name,
    required String slug,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String state,
    required String pincode,
    String? operatingHours,
    String? settingsJson,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         email: email,
         phone: phone,
         address: address,
         city: city,
         state: state,
         pincode: pincode,
         operatingHours: operatingHours,
         settingsJson: settingsJson,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [Library]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Library copyWith({
    _i1.UuidValue? id,
    String? name,
    String? slug,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? pincode,
    Object? operatingHours = _Undefined,
    Object? settingsJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return Library(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      operatingHours: operatingHours is String?
          ? operatingHours
          : this.operatingHours,
      settingsJson: settingsJson is String? ? settingsJson : this.settingsJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}

class LibraryUpdateTable extends _i1.UpdateTable<LibraryTable> {
  LibraryUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> slug(String value) => _i1.ColumnValue(
    table.slug,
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

  _i1.ColumnValue<String, String> address(String value) => _i1.ColumnValue(
    table.address,
    value,
  );

  _i1.ColumnValue<String, String> city(String value) => _i1.ColumnValue(
    table.city,
    value,
  );

  _i1.ColumnValue<String, String> state(String value) => _i1.ColumnValue(
    table.state,
    value,
  );

  _i1.ColumnValue<String, String> pincode(String value) => _i1.ColumnValue(
    table.pincode,
    value,
  );

  _i1.ColumnValue<String, String> operatingHours(String? value) =>
      _i1.ColumnValue(
        table.operatingHours,
        value,
      );

  _i1.ColumnValue<String, String> settingsJson(String? value) =>
      _i1.ColumnValue(
        table.settingsJson,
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

  _i1.ColumnValue<DateTime, DateTime> deletedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.deletedAt,
        value,
      );
}

class LibraryTable extends _i1.Table<_i1.UuidValue> {
  LibraryTable({super.tableRelation}) : super(tableName: 'libraries') {
    updateTable = LibraryUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    slug = _i1.ColumnString(
      'slug',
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
    address = _i1.ColumnString(
      'address',
      this,
    );
    city = _i1.ColumnString(
      'city',
      this,
    );
    state = _i1.ColumnString(
      'state',
      this,
    );
    pincode = _i1.ColumnString(
      'pincode',
      this,
    );
    operatingHours = _i1.ColumnString(
      'operatingHours',
      this,
    );
    settingsJson = _i1.ColumnString(
      'settingsJson',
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
    deletedAt = _i1.ColumnDateTime(
      'deletedAt',
      this,
    );
  }

  late final LibraryUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString slug;

  late final _i1.ColumnString email;

  late final _i1.ColumnString phone;

  late final _i1.ColumnString address;

  late final _i1.ColumnString city;

  late final _i1.ColumnString state;

  late final _i1.ColumnString pincode;

  late final _i1.ColumnString operatingHours;

  late final _i1.ColumnString settingsJson;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnDateTime deletedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    slug,
    email,
    phone,
    address,
    city,
    state,
    pincode,
    operatingHours,
    settingsJson,
    isActive,
    createdAt,
    updatedAt,
    deletedAt,
  ];
}

class LibraryInclude extends _i1.IncludeObject {
  LibraryInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue> get table => Library.t;
}

class LibraryIncludeList extends _i1.IncludeList {
  LibraryIncludeList._({
    _i1.WhereExpressionBuilder<LibraryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Library.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Library.t;
}

class LibraryRepository {
  const LibraryRepository._();

  /// Returns a list of [Library]s matching the given query parameters.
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
  Future<List<Library>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LibraryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LibraryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Library>(
      where: where?.call(Library.t),
      orderBy: orderBy?.call(Library.t),
      orderByList: orderByList?.call(Library.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Library] matching the given query parameters.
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
  Future<Library?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LibraryTable>? where,
    int? offset,
    _i1.OrderByBuilder<LibraryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LibraryTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Library>(
      where: where?.call(Library.t),
      orderBy: orderBy?.call(Library.t),
      orderByList: orderByList?.call(Library.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Library] by its [id] or null if no such row exists.
  Future<Library?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Library>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Library]s in the list and returns the inserted rows.
  ///
  /// The returned [Library]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Library>> insert(
    _i1.DatabaseSession session,
    List<Library> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Library>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Library] and returns the inserted row.
  ///
  /// The returned [Library] will have its `id` field set.
  Future<Library> insertRow(
    _i1.DatabaseSession session,
    Library row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Library>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Library]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Library>> update(
    _i1.DatabaseSession session,
    List<Library> rows, {
    _i1.ColumnSelections<LibraryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Library>(
      rows,
      columns: columns?.call(Library.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Library]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Library> updateRow(
    _i1.DatabaseSession session,
    Library row, {
    _i1.ColumnSelections<LibraryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Library>(
      row,
      columns: columns?.call(Library.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Library] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Library?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<LibraryUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Library>(
      id,
      columnValues: columnValues(Library.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Library]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Library>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<LibraryUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<LibraryTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LibraryTable>? orderBy,
    _i1.OrderByListBuilder<LibraryTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Library>(
      columnValues: columnValues(Library.t.updateTable),
      where: where(Library.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Library.t),
      orderByList: orderByList?.call(Library.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Library]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Library>> delete(
    _i1.DatabaseSession session,
    List<Library> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Library>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Library].
  Future<Library> deleteRow(
    _i1.DatabaseSession session,
    Library row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Library>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Library>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LibraryTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Library>(
      where: where(Library.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LibraryTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Library>(
      where: where?.call(Library.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Library] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LibraryTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Library>(
      where: where(Library.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
