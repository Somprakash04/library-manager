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

import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../entities/library.dart' as _i2;
import '../enums/id_proof_type.dart' as _i3;
import '../enums/student_status.dart' as _i4;
import 'package:library_manager_client/src/protocol/protocol.dart' as _i5;

abstract class Student implements _i1.SerializableModel {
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

  /// The id of the object.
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
