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
import 'package:library_manager_client/src/protocol/protocol.dart' as _i3;

abstract class AuditLog implements _i1.SerializableModel {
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

  /// The id of the object.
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
