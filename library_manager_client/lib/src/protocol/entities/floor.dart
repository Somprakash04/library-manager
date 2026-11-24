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

abstract class Floor implements _i1.SerializableModel {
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

  /// The id of the object.
  _i1.UuidValue id;

  _i1.UuidValue libraryId;

  _i2.Library? branch;

  String name;

  int floorNumber;

  String? description;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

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
