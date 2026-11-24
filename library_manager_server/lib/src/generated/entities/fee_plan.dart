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
import '../enums/fee_duration_unit.dart' as _i3;
import '../enums/shift_timing.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class FeePlan
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  FeePlan._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.name,
    required this.durationUnit,
    required this.durationValue,
    required this.baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required this.shiftTiming,
    bool? isActive,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj(),
       taxRatePercent = taxRatePercent ?? 0.0,
       lateFeePerDay = lateFeePerDay ?? 0.0,
       gracePeriodDays = gracePeriodDays ?? 3,
       includesLocker = includesLocker ?? false,
       isActive = isActive ?? true;

  factory FeePlan({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required _i3.FeeDurationUnit durationUnit,
    required int durationValue,
    required double baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required _i4.ShiftTiming shiftTiming,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _FeePlanImpl;

  factory FeePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeePlan(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      libraryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['libraryId'],
      ),
      branch: jsonSerialization['branch'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.Library>(
              jsonSerialization['branch'],
            ),
      name: jsonSerialization['name'] as String,
      durationUnit: _i3.FeeDurationUnit.fromJson(
        (jsonSerialization['durationUnit'] as String),
      ),
      durationValue: jsonSerialization['durationValue'] as int,
      baseAmount: (jsonSerialization['baseAmount'] as num).toDouble(),
      taxRatePercent: (jsonSerialization['taxRatePercent'] as num?)?.toDouble(),
      lateFeePerDay: (jsonSerialization['lateFeePerDay'] as num?)?.toDouble(),
      gracePeriodDays: jsonSerialization['gracePeriodDays'] as int?,
      includesLocker: jsonSerialization['includesLocker'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['includesLocker']),
      shiftTiming: _i4.ShiftTiming.fromJson(
        (jsonSerialization['shiftTiming'] as String),
      ),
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

  static final t = FeePlanTable();

  static const db = FeePlanRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  String name;

  _i3.FeeDurationUnit durationUnit;

  int durationValue;

  double baseAmount;

  double taxRatePercent;

  double lateFeePerDay;

  int gracePeriodDays;

  bool includesLocker;

  _i4.ShiftTiming shiftTiming;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [FeePlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeePlan copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    String? name,
    _i3.FeeDurationUnit? durationUnit,
    int? durationValue,
    double? baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    _i4.ShiftTiming? shiftTiming,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeePlan',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'name': name,
      'durationUnit': durationUnit.toJson(),
      'durationValue': durationValue,
      'baseAmount': baseAmount,
      'taxRatePercent': taxRatePercent,
      'lateFeePerDay': lateFeePerDay,
      'gracePeriodDays': gracePeriodDays,
      'includesLocker': includesLocker,
      'shiftTiming': shiftTiming.toJson(),
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeePlan',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJsonForProtocol(),
      'name': name,
      'durationUnit': durationUnit.toJson(),
      'durationValue': durationValue,
      'baseAmount': baseAmount,
      'taxRatePercent': taxRatePercent,
      'lateFeePerDay': lateFeePerDay,
      'gracePeriodDays': gracePeriodDays,
      'includesLocker': includesLocker,
      'shiftTiming': shiftTiming.toJson(),
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  static FeePlanInclude include({_i2.LibraryInclude? branch}) {
    return FeePlanInclude._(branch: branch);
  }

  static FeePlanIncludeList includeList({
    _i1.WhereExpressionBuilder<FeePlanTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FeePlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FeePlanTable>? orderByList,
    FeePlanInclude? include,
  }) {
    return FeePlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeePlan.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(FeePlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeePlanImpl extends FeePlan {
  _FeePlanImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String name,
    required _i3.FeeDurationUnit durationUnit,
    required int durationValue,
    required double baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    required _i4.ShiftTiming shiftTiming,
    bool? isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         name: name,
         durationUnit: durationUnit,
         durationValue: durationValue,
         baseAmount: baseAmount,
         taxRatePercent: taxRatePercent,
         lateFeePerDay: lateFeePerDay,
         gracePeriodDays: gracePeriodDays,
         includesLocker: includesLocker,
         shiftTiming: shiftTiming,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [FeePlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeePlan copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    String? name,
    _i3.FeeDurationUnit? durationUnit,
    int? durationValue,
    double? baseAmount,
    double? taxRatePercent,
    double? lateFeePerDay,
    int? gracePeriodDays,
    bool? includesLocker,
    _i4.ShiftTiming? shiftTiming,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return FeePlan(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      name: name ?? this.name,
      durationUnit: durationUnit ?? this.durationUnit,
      durationValue: durationValue ?? this.durationValue,
      baseAmount: baseAmount ?? this.baseAmount,
      taxRatePercent: taxRatePercent ?? this.taxRatePercent,
      lateFeePerDay: lateFeePerDay ?? this.lateFeePerDay,
      gracePeriodDays: gracePeriodDays ?? this.gracePeriodDays,
      includesLocker: includesLocker ?? this.includesLocker,
      shiftTiming: shiftTiming ?? this.shiftTiming,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}

class FeePlanUpdateTable extends _i1.UpdateTable<FeePlanTable> {
  FeePlanUpdateTable(super.table);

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

  _i1.ColumnValue<_i3.FeeDurationUnit, _i3.FeeDurationUnit> durationUnit(
    _i3.FeeDurationUnit value,
  ) => _i1.ColumnValue(
    table.durationUnit,
    value,
  );

  _i1.ColumnValue<int, int> durationValue(int value) => _i1.ColumnValue(
    table.durationValue,
    value,
  );

  _i1.ColumnValue<double, double> baseAmount(double value) => _i1.ColumnValue(
    table.baseAmount,
    value,
  );

  _i1.ColumnValue<double, double> taxRatePercent(double value) =>
      _i1.ColumnValue(
        table.taxRatePercent,
        value,
      );

  _i1.ColumnValue<double, double> lateFeePerDay(double value) =>
      _i1.ColumnValue(
        table.lateFeePerDay,
        value,
      );

  _i1.ColumnValue<int, int> gracePeriodDays(int value) => _i1.ColumnValue(
    table.gracePeriodDays,
    value,
  );

  _i1.ColumnValue<bool, bool> includesLocker(bool value) => _i1.ColumnValue(
    table.includesLocker,
    value,
  );

  _i1.ColumnValue<_i4.ShiftTiming, _i4.ShiftTiming> shiftTiming(
    _i4.ShiftTiming value,
  ) => _i1.ColumnValue(
    table.shiftTiming,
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

class FeePlanTable extends _i1.Table<_i1.UuidValue> {
  FeePlanTable({super.tableRelation}) : super(tableName: 'fee_plans') {
    updateTable = FeePlanUpdateTable(this);
    libraryId = _i1.ColumnUuid(
      'libraryId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    durationUnit = _i1.ColumnEnum(
      'durationUnit',
      this,
      _i1.EnumSerialization.byName,
    );
    durationValue = _i1.ColumnInt(
      'durationValue',
      this,
    );
    baseAmount = _i1.ColumnDouble(
      'baseAmount',
      this,
    );
    taxRatePercent = _i1.ColumnDouble(
      'taxRatePercent',
      this,
      hasDefault: true,
    );
    lateFeePerDay = _i1.ColumnDouble(
      'lateFeePerDay',
      this,
      hasDefault: true,
    );
    gracePeriodDays = _i1.ColumnInt(
      'gracePeriodDays',
      this,
      hasDefault: true,
    );
    includesLocker = _i1.ColumnBool(
      'includesLocker',
      this,
      hasDefault: true,
    );
    shiftTiming = _i1.ColumnEnum(
      'shiftTiming',
      this,
      _i1.EnumSerialization.byName,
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

  late final FeePlanUpdateTable updateTable;

  late final _i1.ColumnUuid libraryId;

  _i2.LibraryTable? _branch;

  late final _i1.ColumnString name;

  late final _i1.ColumnEnum<_i3.FeeDurationUnit> durationUnit;

  late final _i1.ColumnInt durationValue;

  late final _i1.ColumnDouble baseAmount;

  late final _i1.ColumnDouble taxRatePercent;

  late final _i1.ColumnDouble lateFeePerDay;

  late final _i1.ColumnInt gracePeriodDays;

  late final _i1.ColumnBool includesLocker;

  late final _i1.ColumnEnum<_i4.ShiftTiming> shiftTiming;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnDateTime deletedAt;

  _i2.LibraryTable get branch {
    if (_branch != null) return _branch!;
    _branch = _i1.createRelationTable(
      relationFieldName: 'branch',
      field: FeePlan.t.libraryId,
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
    durationUnit,
    durationValue,
    baseAmount,
    taxRatePercent,
    lateFeePerDay,
    gracePeriodDays,
    includesLocker,
    shiftTiming,
    isActive,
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

class FeePlanInclude extends _i1.IncludeObject {
  FeePlanInclude._({_i2.LibraryInclude? branch}) {
    _branch = branch;
  }

  _i2.LibraryInclude? _branch;

  @override
  Map<String, _i1.Include?> get includes => {'branch': _branch};

  @override
  _i1.Table<_i1.UuidValue> get table => FeePlan.t;
}

class FeePlanIncludeList extends _i1.IncludeList {
  FeePlanIncludeList._({
    _i1.WhereExpressionBuilder<FeePlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FeePlan.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => FeePlan.t;
}

class FeePlanRepository {
  const FeePlanRepository._();

  final attachRow = const FeePlanAttachRowRepository._();

  /// Returns a list of [FeePlan]s matching the given query parameters.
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
  Future<List<FeePlan>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FeePlanTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FeePlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FeePlanTable>? orderByList,
    _i1.Transaction? transaction,
    FeePlanInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FeePlan>(
      where: where?.call(FeePlan.t),
      orderBy: orderBy?.call(FeePlan.t),
      orderByList: orderByList?.call(FeePlan.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [FeePlan] matching the given query parameters.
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
  Future<FeePlan?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FeePlanTable>? where,
    int? offset,
    _i1.OrderByBuilder<FeePlanTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FeePlanTable>? orderByList,
    _i1.Transaction? transaction,
    FeePlanInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FeePlan>(
      where: where?.call(FeePlan.t),
      orderBy: orderBy?.call(FeePlan.t),
      orderByList: orderByList?.call(FeePlan.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FeePlan] by its [id] or null if no such row exists.
  Future<FeePlan?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    FeePlanInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FeePlan>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FeePlan]s in the list and returns the inserted rows.
  ///
  /// The returned [FeePlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<FeePlan>> insert(
    _i1.DatabaseSession session,
    List<FeePlan> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<FeePlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [FeePlan] and returns the inserted row.
  ///
  /// The returned [FeePlan] will have its `id` field set.
  Future<FeePlan> insertRow(
    _i1.DatabaseSession session,
    FeePlan row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<FeePlan>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [FeePlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<FeePlan>> update(
    _i1.DatabaseSession session,
    List<FeePlan> rows, {
    _i1.ColumnSelections<FeePlanTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<FeePlan>(
      rows,
      columns: columns?.call(FeePlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FeePlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FeePlan> updateRow(
    _i1.DatabaseSession session,
    FeePlan row, {
    _i1.ColumnSelections<FeePlanTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<FeePlan>(
      row,
      columns: columns?.call(FeePlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FeePlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FeePlan?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<FeePlanUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<FeePlan>(
      id,
      columnValues: columnValues(FeePlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FeePlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<FeePlan>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<FeePlanUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<FeePlanTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FeePlanTable>? orderBy,
    _i1.OrderByListBuilder<FeePlanTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<FeePlan>(
      columnValues: columnValues(FeePlan.t.updateTable),
      where: where(FeePlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeePlan.t),
      orderByList: orderByList?.call(FeePlan.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [FeePlan]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<FeePlan>> delete(
    _i1.DatabaseSession session,
    List<FeePlan> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<FeePlan>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [FeePlan].
  Future<FeePlan> deleteRow(
    _i1.DatabaseSession session,
    FeePlan row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FeePlan>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<FeePlan>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FeePlanTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<FeePlan>(
      where: where(FeePlan.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FeePlanTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<FeePlan>(
      where: where?.call(FeePlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FeePlan] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FeePlanTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FeePlan>(
      where: where(FeePlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FeePlanAttachRowRepository {
  const FeePlanAttachRowRepository._();

  /// Creates a relation between the given [FeePlan] and [Library]
  /// by setting the [FeePlan]'s foreign key `libraryId` to refer to the [Library].
  Future<void> branch(
    _i1.DatabaseSession session,
    FeePlan feePlan,
    _i2.Library branch, {
    _i1.Transaction? transaction,
  }) async {
    if (feePlan.id == null) {
      throw ArgumentError.notNull('feePlan.id');
    }
    if (branch.id == null) {
      throw ArgumentError.notNull('branch.id');
    }

    var $feePlan = feePlan.copyWith(libraryId: branch.id);
    await session.db.updateRow<FeePlan>(
      $feePlan,
      columns: [FeePlan.t.libraryId],
      transaction: transaction,
    );
  }
}
