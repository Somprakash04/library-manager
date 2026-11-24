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
import '../enums/id_proof_type.dart' as _i3;
import '../enums/student_status.dart' as _i4;
import 'package:library_manager_server/src/generated/protocol.dart' as _i5;

abstract class Student
    implements _i1.TableRow<_i1.UuidValue>, _i1.ProtocolSerialization {
  Student._({
    _i1.UuidValue? id,
    required this.libraryId,
    this.branch,
    required this.fullName,
    required this.email,
    required this.phone,
    this.alternatePhone,
    required this.idProofType,
    required this.idProofNumber,
    this.idProofDocumentUrl,
    this.avatarUrl,
    this.permanentAddress,
    this.emergencyContactName,
    this.emergencyContactPhone,
    required this.status,
    required this.registeredAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  }) : id = id ?? const _i1.Uuid().v4obj();

  factory Student({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String fullName,
    required String email,
    required String phone,
    String? alternatePhone,
    required _i3.IdProofType idProofType,
    required String idProofNumber,
    String? idProofDocumentUrl,
    String? avatarUrl,
    String? permanentAddress,
    String? emergencyContactName,
    String? emergencyContactPhone,
    required _i4.StudentStatus status,
    required DateTime registeredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) = _StudentImpl;

  factory Student.fromJson(Map<String, dynamic> jsonSerialization) {
    return Student(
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
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      alternatePhone: jsonSerialization['alternatePhone'] as String?,
      idProofType: _i3.IdProofType.fromJson(
        (jsonSerialization['idProofType'] as String),
      ),
      idProofNumber: jsonSerialization['idProofNumber'] as String,
      idProofDocumentUrl: jsonSerialization['idProofDocumentUrl'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      permanentAddress: jsonSerialization['permanentAddress'] as String?,
      emergencyContactName:
          jsonSerialization['emergencyContactName'] as String?,
      emergencyContactPhone:
          jsonSerialization['emergencyContactPhone'] as String?,
      status: _i4.StudentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      registeredAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['registeredAt'],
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

  static final t = StudentTable();

  static const db = StudentRepository._();

  @override
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  String fullName;

  String email;

  String phone;

  String? alternatePhone;

  _i3.IdProofType idProofType;

  String idProofNumber;

  String? idProofDocumentUrl;

  String? avatarUrl;

  String? permanentAddress;

  String? emergencyContactName;

  String? emergencyContactPhone;

  _i4.StudentStatus status;

  DateTime registeredAt;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? deletedAt;

  @override
  _i1.Table<_i1.UuidValue> get table => t;

  /// Returns a shallow copy of this [Student]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Student copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    _i2.Library? branch,
    String? fullName,
    String? email,
    String? phone,
    String? alternatePhone,
    _i3.IdProofType? idProofType,
    String? idProofNumber,
    String? idProofDocumentUrl,
    String? avatarUrl,
    String? permanentAddress,
    String? emergencyContactName,
    String? emergencyContactPhone,
    _i4.StudentStatus? status,
    DateTime? registeredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Student',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJson(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      if (alternatePhone != null) 'alternatePhone': alternatePhone,
      'idProofType': idProofType.toJson(),
      'idProofNumber': idProofNumber,
      if (idProofDocumentUrl != null) 'idProofDocumentUrl': idProofDocumentUrl,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (permanentAddress != null) 'permanentAddress': permanentAddress,
      if (emergencyContactName != null)
        'emergencyContactName': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergencyContactPhone': emergencyContactPhone,
      'status': status.toJson(),
      'registeredAt': registeredAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Student',
      'id': id.toJson(),
      'libraryId': libraryId.toJson(),
      if (branch != null) 'branch': branch?.toJsonForProtocol(),
      'fullName': fullName,
      'email': email,
      'phone': phone,
      if (alternatePhone != null) 'alternatePhone': alternatePhone,
      'idProofType': idProofType.toJson(),
      'idProofNumber': idProofNumber,
      if (idProofDocumentUrl != null) 'idProofDocumentUrl': idProofDocumentUrl,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (permanentAddress != null) 'permanentAddress': permanentAddress,
      if (emergencyContactName != null)
        'emergencyContactName': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergencyContactPhone': emergencyContactPhone,
      'status': status.toJson(),
      'registeredAt': registeredAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  static StudentInclude include({_i2.LibraryInclude? branch}) {
    return StudentInclude._(branch: branch);
  }

  static StudentIncludeList includeList({
    _i1.WhereExpressionBuilder<StudentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentTable>? orderByList,
    StudentInclude? include,
  }) {
    return StudentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Student.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Student.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentImpl extends Student {
  _StudentImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue libraryId,
    _i2.Library? branch,
    required String fullName,
    required String email,
    required String phone,
    String? alternatePhone,
    required _i3.IdProofType idProofType,
    required String idProofNumber,
    String? idProofDocumentUrl,
    String? avatarUrl,
    String? permanentAddress,
    String? emergencyContactName,
    String? emergencyContactPhone,
    required _i4.StudentStatus status,
    required DateTime registeredAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         libraryId: libraryId,
         branch: branch,
         fullName: fullName,
         email: email,
         phone: phone,
         alternatePhone: alternatePhone,
         idProofType: idProofType,
         idProofNumber: idProofNumber,
         idProofDocumentUrl: idProofDocumentUrl,
         avatarUrl: avatarUrl,
         permanentAddress: permanentAddress,
         emergencyContactName: emergencyContactName,
         emergencyContactPhone: emergencyContactPhone,
         status: status,
         registeredAt: registeredAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [Student]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Student copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? libraryId,
    Object? branch = _Undefined,
    String? fullName,
    String? email,
    String? phone,
    Object? alternatePhone = _Undefined,
    _i3.IdProofType? idProofType,
    String? idProofNumber,
    Object? idProofDocumentUrl = _Undefined,
    Object? avatarUrl = _Undefined,
    Object? permanentAddress = _Undefined,
    Object? emergencyContactName = _Undefined,
    Object? emergencyContactPhone = _Undefined,
    _i4.StudentStatus? status,
    DateTime? registeredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? deletedAt = _Undefined,
  }) {
    return Student(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      branch: branch is _i2.Library? ? branch : this.branch?.copyWith(),
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone is String?
          ? alternatePhone
          : this.alternatePhone,
      idProofType: idProofType ?? this.idProofType,
      idProofNumber: idProofNumber ?? this.idProofNumber,
      idProofDocumentUrl: idProofDocumentUrl is String?
          ? idProofDocumentUrl
          : this.idProofDocumentUrl,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      permanentAddress: permanentAddress is String?
          ? permanentAddress
          : this.permanentAddress,
      emergencyContactName: emergencyContactName is String?
          ? emergencyContactName
          : this.emergencyContactName,
      emergencyContactPhone: emergencyContactPhone is String?
          ? emergencyContactPhone
          : this.emergencyContactPhone,
      status: status ?? this.status,
      registeredAt: registeredAt ?? this.registeredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt is DateTime? ? deletedAt : this.deletedAt,
    );
  }
}

class StudentUpdateTable extends _i1.UpdateTable<StudentTable> {
  StudentUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> libraryId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.libraryId,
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

  _i1.ColumnValue<String, String> alternatePhone(String? value) =>
      _i1.ColumnValue(
        table.alternatePhone,
        value,
      );

  _i1.ColumnValue<_i3.IdProofType, _i3.IdProofType> idProofType(
    _i3.IdProofType value,
  ) => _i1.ColumnValue(
    table.idProofType,
    value,
  );

  _i1.ColumnValue<String, String> idProofNumber(String value) =>
      _i1.ColumnValue(
        table.idProofNumber,
        value,
      );

  _i1.ColumnValue<String, String> idProofDocumentUrl(String? value) =>
      _i1.ColumnValue(
        table.idProofDocumentUrl,
        value,
      );

  _i1.ColumnValue<String, String> avatarUrl(String? value) => _i1.ColumnValue(
    table.avatarUrl,
    value,
  );

  _i1.ColumnValue<String, String> permanentAddress(String? value) =>
      _i1.ColumnValue(
        table.permanentAddress,
        value,
      );

  _i1.ColumnValue<String, String> emergencyContactName(String? value) =>
      _i1.ColumnValue(
        table.emergencyContactName,
        value,
      );

  _i1.ColumnValue<String, String> emergencyContactPhone(String? value) =>
      _i1.ColumnValue(
        table.emergencyContactPhone,
        value,
      );

  _i1.ColumnValue<_i4.StudentStatus, _i4.StudentStatus> status(
    _i4.StudentStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> registeredAt(DateTime value) =>
      _i1.ColumnValue(
        table.registeredAt,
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

class StudentTable extends _i1.Table<_i1.UuidValue> {
  StudentTable({super.tableRelation}) : super(tableName: 'students') {
    updateTable = StudentUpdateTable(this);
    libraryId = _i1.ColumnUuid(
      'libraryId',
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
    alternatePhone = _i1.ColumnString(
      'alternatePhone',
      this,
    );
    idProofType = _i1.ColumnEnum(
      'idProofType',
      this,
      _i1.EnumSerialization.byName,
    );
    idProofNumber = _i1.ColumnString(
      'idProofNumber',
      this,
    );
    idProofDocumentUrl = _i1.ColumnString(
      'idProofDocumentUrl',
      this,
    );
    avatarUrl = _i1.ColumnString(
      'avatarUrl',
      this,
    );
    permanentAddress = _i1.ColumnString(
      'permanentAddress',
      this,
    );
    emergencyContactName = _i1.ColumnString(
      'emergencyContactName',
      this,
    );
    emergencyContactPhone = _i1.ColumnString(
      'emergencyContactPhone',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    registeredAt = _i1.ColumnDateTime(
      'registeredAt',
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

  late final StudentUpdateTable updateTable;

  late final _i1.ColumnUuid libraryId;

  _i2.LibraryTable? _branch;

  late final _i1.ColumnString fullName;

  late final _i1.ColumnString email;

  late final _i1.ColumnString phone;

  late final _i1.ColumnString alternatePhone;

  late final _i1.ColumnEnum<_i3.IdProofType> idProofType;

  late final _i1.ColumnString idProofNumber;

  late final _i1.ColumnString idProofDocumentUrl;

  late final _i1.ColumnString avatarUrl;

  late final _i1.ColumnString permanentAddress;

  late final _i1.ColumnString emergencyContactName;

  late final _i1.ColumnString emergencyContactPhone;

  late final _i1.ColumnEnum<_i4.StudentStatus> status;

  late final _i1.ColumnDateTime registeredAt;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnDateTime deletedAt;

  _i2.LibraryTable get branch {
    if (_branch != null) return _branch!;
    _branch = _i1.createRelationTable(
      relationFieldName: 'branch',
      field: Student.t.libraryId,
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
    fullName,
    email,
    phone,
    alternatePhone,
    idProofType,
    idProofNumber,
    idProofDocumentUrl,
    avatarUrl,
    permanentAddress,
    emergencyContactName,
    emergencyContactPhone,
    status,
    registeredAt,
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

class StudentInclude extends _i1.IncludeObject {
  StudentInclude._({_i2.LibraryInclude? branch}) {
    _branch = branch;
  }

  _i2.LibraryInclude? _branch;

  @override
  Map<String, _i1.Include?> get includes => {'branch': _branch};

  @override
  _i1.Table<_i1.UuidValue> get table => Student.t;
}

class StudentIncludeList extends _i1.IncludeList {
  StudentIncludeList._({
    _i1.WhereExpressionBuilder<StudentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Student.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue> get table => Student.t;
}

class StudentRepository {
  const StudentRepository._();

  final attachRow = const StudentAttachRowRepository._();

  /// Returns a list of [Student]s matching the given query parameters.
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
  Future<List<Student>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentTable>? orderByList,
    _i1.Transaction? transaction,
    StudentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Student>(
      where: where?.call(Student.t),
      orderBy: orderBy?.call(Student.t),
      orderByList: orderByList?.call(Student.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Student] matching the given query parameters.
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
  Future<Student?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentTable>? where,
    int? offset,
    _i1.OrderByBuilder<StudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentTable>? orderByList,
    _i1.Transaction? transaction,
    StudentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Student>(
      where: where?.call(Student.t),
      orderBy: orderBy?.call(Student.t),
      orderByList: orderByList?.call(Student.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Student] by its [id] or null if no such row exists.
  Future<Student?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    StudentInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Student>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Student]s in the list and returns the inserted rows.
  ///
  /// The returned [Student]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Student>> insert(
    _i1.DatabaseSession session,
    List<Student> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Student>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Student] and returns the inserted row.
  ///
  /// The returned [Student] will have its `id` field set.
  Future<Student> insertRow(
    _i1.DatabaseSession session,
    Student row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Student>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Student]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Student>> update(
    _i1.DatabaseSession session,
    List<Student> rows, {
    _i1.ColumnSelections<StudentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Student>(
      rows,
      columns: columns?.call(Student.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Student]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Student> updateRow(
    _i1.DatabaseSession session,
    Student row, {
    _i1.ColumnSelections<StudentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Student>(
      row,
      columns: columns?.call(Student.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Student] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Student?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<StudentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Student>(
      id,
      columnValues: columnValues(Student.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Student]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Student>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<StudentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<StudentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentTable>? orderBy,
    _i1.OrderByListBuilder<StudentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Student>(
      columnValues: columnValues(Student.t.updateTable),
      where: where(Student.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Student.t),
      orderByList: orderByList?.call(Student.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Student]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Student>> delete(
    _i1.DatabaseSession session,
    List<Student> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Student>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Student].
  Future<Student> deleteRow(
    _i1.DatabaseSession session,
    Student row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Student>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Student>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Student>(
      where: where(Student.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Student>(
      where: where?.call(Student.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Student] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Student>(
      where: where(Student.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StudentAttachRowRepository {
  const StudentAttachRowRepository._();

  /// Creates a relation between the given [Student] and [Library]
  /// by setting the [Student]'s foreign key `libraryId` to refer to the [Library].
  Future<void> branch(
    _i1.DatabaseSession session,
    Student student,
    _i2.Library branch, {
    _i1.Transaction? transaction,
  }) async {
    if (student.id == null) {
      throw ArgumentError.notNull('student.id');
    }
    if (branch.id == null) {
      throw ArgumentError.notNull('branch.id');
    }

    var $student = student.copyWith(libraryId: branch.id);
    await session.db.updateRow<Student>(
      $student,
      columns: [Student.t.libraryId],
      transaction: transaction,
    );
  }
}
